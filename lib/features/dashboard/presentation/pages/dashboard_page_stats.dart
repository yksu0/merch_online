import 'package:flutter/material.dart';
import '../../../../core/constants/app_constants.dart';

class OwnerStatsGrid extends StatelessWidget {
  const OwnerStatsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        Row(
          children: [
            Expanded(
              child: StatCard(
                icon: Icons.restaurant,
                iconColor: AppColors.amberFlame,
                iconBg: Color(0x33F5B041),
                value: '12',
                label: 'Menu Items',
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              child: StatCard(
                icon: Icons.payments,
                iconColor: AppColors.evergreen,
                iconBg: Color(0x66E7D087),
                value: '₱12,540',
                label: "Today's Revenue",
              ),
            ),
          ],
        ),
        SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: StatCard(
                icon: Icons.people,
                iconColor: AppColors.evergreen,
                iconBg: Color(0x3384A98C),
                value: '5',
                label: 'Active Staff',
              ),
            ),
            SizedBox(width: 16),
            Expanded(child: SizedBox()),
          ],
        ),
      ],
    );
  }
}

class StaffStatsGrid extends StatelessWidget {
  const StaffStatsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        Row(
          children: [
            Expanded(
              child: StatCard(
                icon: Icons.assignment,
                iconColor: AppColors.turfGreen,
                iconBg: Color(0x3384A98C),
                value: '8',
                label: 'Pending Orders',
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              child: StatCard(
                icon: Icons.schedule,
                iconColor: AppColors.amberFlame,
                iconBg: Color(0x33F5B041),
                value: '3',
                label: 'In Progress',
              ),
            ),
          ],
        ),
        SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: StatCard(
                icon: Icons.check_circle,
                iconColor: AppColors.evergreen,
                iconBg: Color(0x66E7D087),
                value: '27',
                label: 'Completed Today',
              ),
            ),
            SizedBox(width: 16),
            Expanded(child: SizedBox()),
          ],
        ),
      ],
    );
  }
}

class StatCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final Color iconBg;
  final String value;
  final String label;

  const StatCard({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: iconColor, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  value,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: AppColors.evergreen,
                        fontWeight: AppTypography.bold,
                      ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  label,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.evergreen.withOpacity(0.6),
                      ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
