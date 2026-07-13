import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../../core/constants/color_constants.dart';
import '../../core/constants/app_constants.dart';
import '../../core/utils/snackbar_helper.dart';
import '../../models/enums.dart';
import 'providers/issue_providers.dart';

class ReportIssueScreen extends ConsumerStatefulWidget {
  final String? operationId;

  const ReportIssueScreen({super.key, this.operationId});

  @override
  ConsumerState<ReportIssueScreen> createState() => _ReportIssueScreenState();
}

class _ReportIssueScreenState extends ConsumerState<ReportIssueScreen> {
  IssueType _selectedType = IssueType.equipment;
  IssuePriority _selectedPriority = IssuePriority.medium;
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final List<File> _attachedImages = [];

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final issueState = ref.watch(issueProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Report Issue'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Issue Type',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: IssueType.values.map((type) {
                final isSelected = type == _selectedType;
                final color = _issueTypeColor(type);
                return GestureDetector(
                  onTap: () => setState(() => _selectedType = type),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? color.withValues(alpha: 0.15)
                          : AppColors.card,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: isSelected ? color : AppColors.divider,
                        width: isSelected ? 1.5 : 1,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _issueTypeIcon(type),
                          size: 16,
                          color: isSelected ? color : AppColors.textSecondary,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          type.displayName,
                          style: TextStyle(
                            color: isSelected ? color : AppColors.textSecondary,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 20),

            const Text(
              'Priority',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: IssuePriority.values.map((priority) {
                final isSelected = priority == _selectedPriority;
                final color = _priorityColor(priority);
                return Expanded(
                  child: GestureDetector(
                    onTap: () =>
                        setState(() => _selectedPriority = priority),
                    child: Container(
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? color.withValues(alpha: 0.15)
                            : AppColors.card,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: isSelected ? color : AppColors.divider,
                        ),
                      ),
                      child: Column(
                        children: [
                          Icon(
                            Icons.flag_outlined,
                            size: 18,
                            color: isSelected
                                ? color
                                : AppColors.textSecondary,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            priority.displayName,
                            style: TextStyle(
                              color: isSelected
                                  ? color
                                  : AppColors.textSecondary,
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Issue Title',
                hintText: 'Brief description of the issue',
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: _descriptionController,
              decoration: const InputDecoration(
                labelText: 'Description',
                hintText: 'Detailed description...',
              ),
              maxLines: 4,
            ),

            const SizedBox(height: 20),

            const Text(
              'Attachments',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                _ImageActionButton(
                  icon: Icons.camera_alt_outlined,
                  label: 'Camera',
                  onTap: () => _pickImage(ImageSource.camera),
                ),
                const SizedBox(width: 8),
                _ImageActionButton(
                  icon: Icons.photo_library_outlined,
                  label: 'Gallery',
                  onTap: () => _pickImage(ImageSource.gallery),
                ),
              ],
            ),
            if (_attachedImages.isNotEmpty) ...[
              const SizedBox(height: 12),
              SizedBox(
                height: 80,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _attachedImages.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    return Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.file(
                            _attachedImages[index],
                            width: 80,
                            height: 80,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Positioned(
                          top: 4,
                          right: 4,
                          child: GestureDetector(
                            onTap: () {
                              setState(() =>
                                  _attachedImages.removeAt(index));
                            },
                            child: Container(
                              padding: const EdgeInsets.all(2),
                              decoration: const BoxDecoration(
                                color: AppColors.danger,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.close,
                                  size: 12, color: Colors.white),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],

            const SizedBox(height: 32),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: issueState.isLoading ? null : _onSubmit,
                icon: issueState.isLoading
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.send_outlined, size: 18),
                label: Text(issueState.isLoading ? 'Submitting...' : 'Submit'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      final picker = ImagePicker();
      final image = await picker.pickImage(source: source);
      if (image != null) {
        setState(() => _attachedImages.add(File(image.path)));
      }
    } catch (e) {
      if (mounted) {
        SnackbarHelper.show(
          context,
          message: 'Failed to pick image',
          type: SnackBarType.error,
        );
      }
    }
  }

  void _onSubmit() {
    if (_titleController.text.isEmpty) {
      SnackbarHelper.show(
        context,
        message: 'Please enter a title',
        type: SnackBarType.warning,
      );
      return;
    }

    final operationId = widget.operationId ?? 'default-operation';

    ref.read(issueProvider.notifier).reportIssue(
          operationId,
          type: _selectedType,
          priority: _selectedPriority,
          title: _titleController.text,
          description: _descriptionController.text,
        );

    SnackbarHelper.show(
      context,
      message: 'Issue reported successfully',
      type: SnackBarType.success,
    );
    context.pop();
  }

  Color _issueTypeColor(IssueType type) {
    return switch (type) {
      IssueType.equipment => AppColors.issueEquipment,
      IssueType.material => AppColors.issueMaterial,
      IssueType.safety => AppColors.issueSafety,
      IssueType.process => AppColors.issueProcess,
      IssueType.quality => AppColors.issueQuality,
      IssueType.environment => AppColors.issueEnvironment,
      IssueType.other => AppColors.issueOther,
    };
  }

  IconData _issueTypeIcon(IssueType type) {
    return switch (type) {
      IssueType.equipment => Icons.build_outlined,
      IssueType.material => Icons.inventory_2_outlined,
      IssueType.safety => Icons.health_and_safety_outlined,
      IssueType.process => Icons.person_outlined,
      IssueType.quality => Icons.star_border_outlined,
      IssueType.environment => Icons.handyman_outlined,
      IssueType.other => Icons.more_horiz_outlined,
    };
  }

  Color _priorityColor(IssuePriority priority) {
    return switch (priority) {
      IssuePriority.critical => AppColors.priorityCritical,
      IssuePriority.high => AppColors.priorityHigh,
      IssuePriority.medium => AppColors.priorityMedium,
      IssuePriority.low => AppColors.priorityLow,
    };
  }
}

class _ImageActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ImageActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AppColors.divider),
          ),
          child: Column(
            children: [
              Icon(icon, color: AppColors.primary, size: 24),
              const SizedBox(height: 4),
              Text(
                label,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
