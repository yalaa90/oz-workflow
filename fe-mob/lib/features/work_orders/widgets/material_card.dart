import 'package:flutter/material.dart';
import '../../../core/constants/color_constants.dart';
import '../../../core/constants/app_constants.dart';

class MaterialCard extends StatelessWidget {
  final String? materialId;
  final String? materialName;
  final String? description;
  final double? quantity;
  final double? allocated;
  final String? unit;

  const MaterialCard({
    super.key,
    this.materialId,
    this.materialName,
    this.description,
    this.quantity,
    this.allocated,
    this.unit,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppConstants.cardBorderRadius),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.inventory_2_outlined,
                  size: 18, color: AppColors.primary),
              SizedBox(width: 8),
              Text(
                'Material Information',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          if (materialName != null)
            _InfoRow(label: 'Name', value: materialName!),
          if (description != null) ...[
            const SizedBox(height: 6),
            _InfoRow(label: 'Description', value: description!),
          ],
          if (quantity != null) ...[
            const SizedBox(height: 6),
            _InfoRow(
              label: 'Required',
              value: '${quantity!.toStringAsFixed(1)} ${unit ?? ''}',
            ),
          ],
          if (allocated != null) ...[
            const SizedBox(height: 6),
            _InfoRow(
              label: 'Allocated',
              value: '${allocated!.toStringAsFixed(1)} ${unit ?? ''}',
            ),
          ],
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 80,
          child: Text(
            label,
            style: const TextStyle(
              color: AppColors.textTertiary,
              fontSize: 12,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}
