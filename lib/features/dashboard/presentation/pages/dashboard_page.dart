import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../shared/widgets/common_widgets.dart';
import '../../../../shared/models/user_model.dart';
import 'dashboard_page_stats.dart';

class DashboardPage extends ConsumerStatefulWidget {
  final UserRole userRole;

  const DashboardPage({
    super.key,
    required this.userRole,
  });

  @override
  ConsumerState<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends ConsumerState<DashboardPage> {
  @override
  Widget build(BuildContext context) {
    if (widget.userRole == UserRole.owner) {
      return _OwnerDashboardBody(
        onOpenMenu: () {},
      );
    }

    return _StaffDashboardBody(
      onOpenMenu: () {},
    );
  }
}

class _OwnerDashboardBody extends StatelessWidget {
  final VoidCallback onOpenMenu;

  const _OwnerDashboardBody({
    required this.onOpenMenu,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          OwnerStatsGrid(),
          SizedBox(height: 24),
          _OwnerPendingActionsSection(),
          SizedBox(height: 24),
          _OwnerSnapshotGrid(),
          SizedBox(height: 24),
          _OwnerRecentActivity(),
          SizedBox(height: 24),
          _OwnerQuickActions(),
        ],
      ),
    );
  }
}

class _StaffDashboardBody extends StatelessWidget {
  final VoidCallback onOpenMenu;

  const _StaffDashboardBody({
    required this.onOpenMenu,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _StaffStatsGrid(),
          const SizedBox(height: 16),
          _StaffActiveOrders(),
          const SizedBox(height: 16),
          _StaffInProgress(),
          const SizedBox(height: 16),
          _StaffRiderStatus(),
          const SizedBox(height: 16),
          _StaffLowStock(),
          const SizedBox(height: 16),
          _StaffRecentActivity(),
          const SizedBox(height: 16),
          _StaffQuickActions(),
          const SizedBox(height: 80),
        ],
      ),
    );
  }
}

class _StaffStatsGrid extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _StaffStatCard(
          icon: Icons.assignment,
          iconBg: AppColors.turfGreen.withOpacity(0.2),
          iconColor: AppColors.turfGreen,
          value: '8',
          label: 'PENDING ORDERS',
          showBadge: true,
        ),
        const SizedBox(height: 12),
        _StaffStatCard(
          icon: Icons.schedule,
          iconBg: AppColors.amberFlame.withOpacity(0.2),
          iconColor: AppColors.amberFlame,
          value: '3',
          label: 'IN PROGRESS',
        ),
        const SizedBox(height: 12),
        _StaffStatCard(
          icon: Icons.check_circle,
          iconBg: AppColors.lightGold.withOpacity(0.4),
          iconColor: AppColors.evergreen,
          value: '27',
          label: 'COMPLETED TODAY',
        ),
      ],
    );
  }
}

class _StaffStatCard extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String value;
  final String label;
  final bool showBadge;

  const _StaffStatCard({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.value,
    required this.label,
    this.showBadge = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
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
              children: [
                Text(
                  value,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: AppColors.evergreen,
                        fontWeight: AppTypography.bold,
                      ),
                ),
                Text(
                  label,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.evergreen.withOpacity(0.6),
                        fontSize: 11,
                      ),
                ),
              ],
            ),
          ),
          if (showBadge)
            Container(
              width: 24,
              height: 24,
              decoration: const BoxDecoration(
                color: AppColors.merchantDanger,
                shape: BoxShape.circle,
              ),
              child: const Center(
                child: Text(
                  '!',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final Widget child;

  const _SectionCard({required this.child});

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
      child: child,
    );
  }
}

class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;

  const _QuickAction({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.porcelain,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.turfGreen, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.evergreen,
                    fontWeight: AppTypography.semiBold,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OwnerPendingActionsSection extends StatelessWidget {
  const _OwnerPendingActionsSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Pending Actions',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: AppColors.evergreen,
                fontWeight: AppTypography.bold,
              ),
        ),
        const SizedBox(height: 12),
        const Column(
          children: [
            _PendingPasswordResetCard(),
            SizedBox(height: 16),
            _PendingExpiringInviteCodesCard(),
            SizedBox(height: 16),
            _PendingInvitationsCard(),
          ],
        ),
      ],
    );
  }
}

class _PendingActionShell extends StatelessWidget {
  final Color borderColor;
  final Widget child;

  const _PendingActionShell({
    required this.borderColor,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 16,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _PendingHeader extends StatelessWidget {
  final Color iconBg;
  final Color iconColor;
  final IconData icon;
  final String title;
  final String subtitle;
  final Widget badge;

  const _PendingHeader({
    required this.iconBg,
    required this.iconColor,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.badge,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: iconBg,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: iconColor, size: 22),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.evergreen,
                      fontWeight: AppTypography.semiBold,
                    ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.evergreen.withOpacity(0.6),
                    ),
              ),
            ],
          ),
        ),
        badge,
      ],
    );
  }
}

class _PendingBadge extends StatelessWidget {
  final String value;
  final Color bg;
  final Color fg;

  const _PendingBadge({
    required this.value,
    required this.bg,
    required this.fg,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        value,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: fg,
              fontWeight: AppTypography.bold,
              height: 1.0,
            ),
      ),
    );
  }
}

class _PendingFooterLink extends StatelessWidget {
  final String text;

  const _PendingFooterLink({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Center(
        child: Text(
          text,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.turfGreen,
                fontWeight: AppTypography.semiBold,
              ),
        ),
      ),
    );
  }
}

class _PendingPasswordResetCard extends StatelessWidget {
  const _PendingPasswordResetCard();

  @override
  Widget build(BuildContext context) {
    return _PendingActionShell(
      borderColor: AppColors.merchantDanger,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const _PendingHeader(
            iconBg: Color(0xFFFFE4E6),
            iconColor: AppColors.merchantDanger,
            icon: Icons.vpn_key,
            title: 'Password Reset Requests',
            subtitle: '1 pending approval',
            badge: _PendingBadge(
              value: '1',
              bg: AppColors.merchantDanger,
              fg: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.porcelain,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Carlos Mendoza',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppColors.evergreen,
                              fontWeight: AppTypography.semiBold,
                            ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Requested 3 hours ago',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.evergreen.withOpacity(0.6),
                            ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Row(
                  children: [
                    _MiniIconButton(
                      icon: Icons.check,
                      bg: const Color(0xFFE4F7EC),
                      fg: AppColors.merchantSuccess,
                      onPressed: () {},
                    ),
                    const SizedBox(width: 10),
                    _MiniIconButton(
                      icon: Icons.close,
                      bg: const Color(0xFFFFE4E6),
                      fg: AppColors.merchantDanger,
                      onPressed: () {},
                    ),
                  ],
                ),
              ],
            ),
          ),
          const _PendingFooterLink(text: 'View All Requests'),
        ],
      ),
    );
  }
}

class _PendingExpiringInviteCodesCard extends StatelessWidget {
  const _PendingExpiringInviteCodesCard();

  @override
  Widget build(BuildContext context) {
    return _PendingActionShell(
      borderColor: AppColors.amberFlame,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const _PendingHeader(
            iconBg: Color(0xFFFFF3D4),
            iconColor: AppColors.amberFlame,
            icon: Icons.schedule,
            title: 'Expiring Invite Codes',
            subtitle: '1 code expires soon',
            badge: _PendingBadge(
              value: '!',
              bg: AppColors.amberFlame,
              fg: AppColors.evergreen,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.porcelain,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'GT-2026-D4E5F6',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppColors.evergreen,
                              fontWeight: AppTypography.semiBold,
                            ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Expires tomorrow (Jan 7)',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.amberFlame,
                              fontWeight: AppTypography.semiBold,
                            ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                _MiniIconButton(
                  icon: Icons.content_copy,
                  bg: const Color(0xFFE4F7EC),
                  fg: AppColors.turfGreen,
                  onPressed: () {},
                ),
              ],
            ),
          ),
          const _PendingFooterLink(text: 'Manage Codes'),
        ],
      ),
    );
  }
}

class _PendingInvitationsCard extends StatelessWidget {
  const _PendingInvitationsCard();

  @override
  Widget build(BuildContext context) {
    return _PendingActionShell(
      borderColor: AppColors.turfGreen.withOpacity(0.35),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _PendingHeader(
            iconBg: const Color(0xFFE4F7EC),
            iconColor: AppColors.turfGreen,
            icon: Icons.mail_outline,
            title: 'Pending Invitations',
            subtitle: '2 unused codes',
            badge: _PendingBadge(
              value: '2',
              bg: AppColors.turfGreen,
              fg: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Invite codes ready to share with new staff members',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.evergreen.withOpacity(0.65),
                ),
          ),
          const _PendingFooterLink(text: 'View All Codes'),
        ],
      ),
    );
  }
}

class _MiniIconButton extends StatelessWidget {
  final IconData icon;
  final Color bg;
  final Color fg;
  final VoidCallback onPressed;

  const _MiniIconButton({
    required this.icon,
    required this.bg,
    required this.fg,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 36,
      height: 36,
      child: Material(
        color: bg,
        borderRadius: BorderRadius.circular(10),
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: onPressed,
          child: Icon(icon, color: fg, size: 18),
        ),
      ),
    );
  }
}

class _OwnerSnapshotGrid extends StatelessWidget {
  const _OwnerSnapshotGrid();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isTwoColumn = constraints.maxWidth >= 700;

        if (!isTwoColumn) {
          return const Column(
            children: [
              _OwnerRevenueTrendCard(),
              SizedBox(height: 16),
              _OwnerTopSellingTodayCard(),
            ],
          );
        }

        return const Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: _OwnerRevenueTrendCard()),
            SizedBox(width: 16),
            Expanded(child: _OwnerTopSellingTodayCard()),
          ],
        );
      },
    );
  }
}

class _OwnerRevenueTrendCard extends StatelessWidget {
  const _OwnerRevenueTrendCard();

  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Revenue Trend',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppColors.evergreen,
                      fontWeight: AppTypography.bold,
                    ),
              ),
              Text(
                'Full Analytics',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.turfGreen,
                      fontWeight: AppTypography.semiBold,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            height: 160,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.porcelain,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: const [
                _ChartBar(heightFactor: 0.45),
                SizedBox(width: 8),
                _ChartBar(heightFactor: 0.62),
                SizedBox(width: 8),
                _ChartBar(heightFactor: 0.55),
                SizedBox(width: 8),
                _ChartBar(heightFactor: 0.78),
                SizedBox(width: 8),
                _ChartBar(heightFactor: 0.85),
                SizedBox(width: 8),
                _ChartBar(heightFactor: 0.72),
                SizedBox(width: 8),
                _ChartBar(heightFactor: 1.0),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Row(
            children: [
              Expanded(child: _SummaryItem(label: 'This Week', value: '₱78,750')),
              Expanded(child: _SummaryItem(label: 'Avg Daily', value: '₱11,250')),
            ],
          ),
        ],
      ),
    );
  }
}

class _OwnerTopSellingTodayCard extends StatelessWidget {
  const _OwnerTopSellingTodayCard();

  @override
  Widget build(BuildContext context) {
    final items = const [
      (1, 'Chicken\nInasal', '248\norders', '₱37,200'),
      (2, 'Adobo', '186\norders', '₱27,900'),
      (3, 'Halo-\nHalo', '164\norders', '₱16,400'),
    ];

    return _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Top Selling Today',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppColors.evergreen,
                      fontWeight: AppTypography.bold,
                    ),
              ),
              Text(
                'View All',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.turfGreen,
                      fontWeight: AppTypography.semiBold,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...items.map(
            (e) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _TopSellingCompactRow(
                rank: e.$1,
                name: e.$2,
                sales: e.$3,
                revenue: e.$4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ChartBar extends StatelessWidget {
  final double heightFactor;

  const _ChartBar({required this.heightFactor});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: FractionallySizedBox(
        heightFactor: heightFactor,
        alignment: Alignment.bottomCenter,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
            gradient: const LinearGradient(
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
              colors: [AppColors.turfGreen, AppColors.lightGold],
            ),
          ),
        ),
      ),
    );
  }
}

class _SummaryItem extends StatelessWidget {
  final String label;
  final String value;

  const _SummaryItem({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.evergreen.withOpacity(0.6),
              ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: AppColors.turfGreen,
                fontWeight: AppTypography.bold,
              ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

class _TopSellingCompactRow extends StatelessWidget {
  final int rank;
  final String name;
  final String sales;
  final String revenue;

  const _TopSellingCompactRow({
    required this.rank,
    required this.name,
    required this.sales,
    required this.revenue,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.porcelain,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 30,
            height: 30,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.evergreen,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              '$rank',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.white,
                    fontWeight: AppTypography.bold,
                  ),
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.fastfood, color: AppColors.statusOffline, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.evergreen,
                        fontWeight: AppTypography.semiBold,
                      ),
                ),
                const SizedBox(height: 2),
                Text(
                  sales,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.evergreen.withOpacity(0.55),
                      ),
                ),
              ],
            ),
          ),
          Text(
            revenue,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.turfGreen,
                  fontWeight: AppTypography.bold,
                ),
          ),
        ],
      ),
    );
  }
}

class _OwnerRecentActivity extends StatefulWidget {
  const _OwnerRecentActivity();

  @override
  State<_OwnerRecentActivity> createState() => _OwnerRecentActivityState();
}

class _OwnerRecentActivityState extends State<_OwnerRecentActivity> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final items = const [
      (_ActivityType.success, 'Elena Torres registered with invite\ncode', '5 hours ago'),
      (_ActivityType.online, 'Maria Santos logged in', '2 hours ago'),
      (_ActivityType.warning, 'Carlos Mendoza requested\npassword reset', '3 hours ago'),
      (_ActivityType.deactivated, 'Roberto Garcia was deactivated', 'Yesterday at 4:10 PM'),
      (_ActivityType.info, 'New invite code GT-2026-D4E5F6\ngenerated', 'Yesterday at 2:30 PM'),
    ];

    return _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Recent Activity',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.evergreen,
                  fontWeight: AppTypography.bold,
                ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 260,
            child: Scrollbar(
              controller: _scrollController,
              thumbVisibility: true,
              child: ListView.separated(
                controller: _scrollController,
                itemCount: items.length,
                itemBuilder: (context, index) {
                  final e = items[index];
                  return _ActivityRow(type: e.$1, text: e.$2, time: e.$3);
                },
                separatorBuilder: (context, index) => const SizedBox(height: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

enum _ActivityType { success, online, warning, deactivated, info }

class _ActivityRow extends StatelessWidget {
  final _ActivityType type;
  final String text;
  final String time;

  const _ActivityRow({
    required this.type,
    required this.text,
    required this.time,
  });

  Color get _bg {
    switch (type) {
      case _ActivityType.success:
        return const Color(0xFFE4F7EC);
      case _ActivityType.online:
        return const Color(0xFFE4F7EC);
      case _ActivityType.warning:
        return const Color(0xFFFFF3D4);
      case _ActivityType.deactivated:
        return const Color(0xFFFFE4E6);
      case _ActivityType.info:
        return const Color(0xFFE9ECEF);
    }
  }

  Color get _fg {
    switch (type) {
      case _ActivityType.success:
        return AppColors.turfGreen;
      case _ActivityType.online:
        return AppColors.turfGreen;
      case _ActivityType.warning:
        return AppColors.amberFlame;
      case _ActivityType.deactivated:
        return AppColors.merchantDanger;
      case _ActivityType.info:
        return AppColors.statusOffline;
    }
  }

  IconData get _icon {
    switch (type) {
      case _ActivityType.success:
        return Icons.how_to_reg;
      case _ActivityType.online:
        return Icons.login;
      case _ActivityType.warning:
        return Icons.vpn_key;
      case _ActivityType.deactivated:
        return Icons.block;
      case _ActivityType.info:
        return Icons.confirmation_number;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.porcelain,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: _bg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(_icon, color: _fg, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  text,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.evergreen,
                        fontWeight: AppTypography.medium,
                      ),
                ),
                const SizedBox(height: 2),
                Text(
                  time,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.evergreen.withOpacity(0.55),
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _OwnerQuickActions extends StatelessWidget {
  const _OwnerQuickActions();

  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Quick Actions',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.evergreen,
                  fontWeight: AppTypography.bold,
                ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 52,
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.turfGreen,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: Text(
                'Generate Invite Code',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: AppTypography.semiBold,
                      color: Colors.white,
                    ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          const _QuickAction(icon: Icons.add_circle, label: 'Add Menu Item'),
          const SizedBox(height: 12),
          const _QuickAction(icon: Icons.trending_up, label: 'View Full Analytics'),
          const SizedBox(height: 12),
          const _QuickAction(icon: Icons.people, label: 'Manage Staff'),
        ],
      ),
    );
  }
}

class _StaffActiveOrders extends StatelessWidget {
  const _StaffActiveOrders();

  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Active Orders',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppColors.evergreen,
                      fontWeight: AppTypography.bold,
                    ),
              ),
              Text(
                'View All',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.turfGreen,
                      fontWeight: AppTypography.semiBold,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const _StaffOrderListItem(
            orderId: '#1234',
            timeAgo: '5 minutes ago',
            items: '2x Chicken Inasal, 1x Halo-Halo',
            table: 'Table 7',
            priority: _OrderPriority.high,
          ),
          const SizedBox(height: 12),
          const _StaffOrderListItem(
            orderId: '#1233',
            timeAgo: '8 minutes ago',
            items: '1x Adobo, 1x Iced Coffee',
            table: 'Table 3',
            priority: _OrderPriority.medium,
          ),
          const SizedBox(height: 12),
          const _StaffOrderListItem(
            orderId: '#1232',
            timeAgo: '12 minutes ago',
            items: '3x Lumpia, 1x Sisig',
            table: 'Table 5',
            priority: _OrderPriority.low,
          ),
        ],
      ),
    );
  }
}

enum _OrderPriority { high, medium, low }

class _StaffOrderListItem extends StatelessWidget {
  final String orderId;
  final String timeAgo;
  final String items;
  final String table;
  final _OrderPriority priority;

  const _StaffOrderListItem({
    required this.orderId,
    required this.timeAgo,
    required this.items,
    required this.table,
    required this.priority,
  });

  Color get _priorityColor {
    switch (priority) {
      case _OrderPriority.high:
        return AppColors.merchantDanger;
      case _OrderPriority.medium:
        return AppColors.amberFlame;
      case _OrderPriority.low:
        return AppColors.turfGreen;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.porcelain,
        borderRadius: BorderRadius.circular(12),
        border: Border(left: BorderSide(color: _priorityColor, width: 3)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  orderId,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.evergreen,
                        fontWeight: AppTypography.bold,
                      ),
                ),
                Text(
                  timeAgo,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.evergreen.withOpacity(0.5),
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  items,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.evergreen,
                      ),
                ),
                const SizedBox(height: 2),
                Text(
                  table,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.evergreen.withOpacity(0.6),
                        fontWeight: AppTypography.semiBold,
                      ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          SizedBox(
            height: 36,
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.check, size: 18),
              label: const Text('Accept'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.turfGreen,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StaffInProgress extends StatelessWidget {
  const _StaffInProgress();

  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            'In Progress',
            style: TextStyle(
              color: AppColors.evergreen,
              fontWeight: AppTypography.bold,
              fontSize: 16,
            ),
          ),
          SizedBox(height: 16),
          _InProgressOrder(
            orderId: '#1230',
            timeAgo: '15 minutes ago',
            items: '2x Pancit Canton, 1x Leche Flan',
            table: 'Table 2',
            progress: 0.60,
          ),
          SizedBox(height: 12),
          _InProgressOrder(
            orderId: '#1229',
            timeAgo: '20 minutes ago',
            items: '1x Beef Tapa, 1x Buko Juice',
            table: 'Table 9',
            progress: 0.85,
          ),
        ],
      ),
    );
  }
}

class _InProgressOrder extends StatelessWidget {
  final String orderId;
  final String timeAgo;
  final String items;
  final String table;
  final double progress;

  const _InProgressOrder({
    required this.orderId,
    required this.timeAgo,
    required this.items,
    required this.table,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.porcelain,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.evergreen.withOpacity(0.1)),
      ),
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
                      orderId,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.evergreen,
                            fontWeight: AppTypography.bold,
                          ),
                    ),
                    Text(
                      timeAgo,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.evergreen.withOpacity(0.5),
                          ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 36,
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.done_all, size: 18),
                  label: const Text('Complete'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.amberFlame,
                    foregroundColor: AppColors.evergreen,
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            items,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.evergreen,
                ),
          ),
          const SizedBox(height: 2),
          Text(
            table,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.evergreen.withOpacity(0.6),
                  fontWeight: AppTypography.semiBold,
                ),
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(3),
            child: LinearProgressIndicator(
              minHeight: 6,
              value: progress,
              backgroundColor: AppColors.evergreen.withOpacity(0.1),
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.turfGreen),
            ),
          ),
        ],
      ),
    );
  }
}

class _StaffRiderStatus extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.delivery_dining, color: AppColors.turfGreen, size: 22),
              const SizedBox(width: 8),
              Text(
                'Rider Status',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppColors.evergreen,
                      fontWeight: AppTypography.bold,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _RiderStatusItem(
                  count: '2',
                  label: 'Available',
                  color: AppColors.turfGreen,
                ),
              ),
              Expanded(
                child: _RiderStatusItem(
                  count: '1',
                  label: 'On Delivery',
                  color: AppColors.amberFlame,
                ),
              ),
              Expanded(
                child: _RiderStatusItem(
                  count: '0',
                  label: 'Offline',
                  color: AppColors.statusOffline,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RiderStatusItem extends StatelessWidget {
  final String count;
  final String label;
  final Color color;

  const _RiderStatusItem({
    required this.count,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          count,
          style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                color: color,
                fontWeight: AppTypography.bold,
              ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.evergreen.withOpacity(0.6),
              ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

class _StaffLowStock extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.warning, color: AppColors.amberFlame, size: 22),
                  const SizedBox(width: 8),
                  Text(
                    'Low Stock',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: AppColors.evergreen,
                          fontWeight: AppTypography.bold,
                        ),
                  ),
                ],
              ),
              Text(
                'View Menu',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.turfGreen,
                      fontWeight: AppTypography.semiBold,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _LowStockItem(
            icon: Icons.restaurant,
            name: 'Halo-Halo',
            count: '3 left',
            isCritical: true,
          ),
          const SizedBox(height: 12),
          _LowStockItem(
            icon: Icons.restaurant,
            name: 'Leche Flan',
            count: '5 left',
            isCritical: true,
          ),
          const SizedBox(height: 12),
          _LowStockItem(
            icon: Icons.local_cafe,
            name: 'Buko Juice',
            count: '8 left',
            isCritical: false,
          ),
        ],
      ),
    );
  }
}

class _LowStockItem extends StatelessWidget {
  final IconData icon;
  final String name;
  final String count;
  final bool isCritical;

  const _LowStockItem({
    required this.icon,
    required this.name,
    required this.count,
    required this.isCritical,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.porcelain.withOpacity(0.5),
        borderRadius: BorderRadius.circular(10),
        border: Border(
          left: BorderSide(
            color: isCritical ? AppColors.merchantDanger : AppColors.amberFlame,
            width: 3,
          ),
        ),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.evergreen.withOpacity(0.6), size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              name,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.evergreen,
                    fontWeight: AppTypography.semiBold,
                  ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: isCritical
                  ? AppColors.merchantDanger.withOpacity(0.15)
                  : AppColors.amberFlame.withOpacity(0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              count,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: isCritical ? AppColors.merchantDanger : AppColors.amberFlame,
                    fontWeight: AppTypography.bold,
                    fontSize: 11,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StaffRecentActivity extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Recent Activity',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.evergreen,
                  fontWeight: AppTypography.bold,
                ),
          ),
          const SizedBox(height: 16),
          _ActivityItem(
            icon: Icons.local_shipping,
            iconBg: AppColors.turfGreen.withOpacity(0.15),
            iconColor: AppColors.turfGreen,
            text: 'Order #1227 out for delivery',
            time: '5 min ago',
          ),
          const SizedBox(height: 12),
          _ActivityItem(
            icon: Icons.add_circle,
            iconBg: AppColors.turfGreen.withOpacity(0.15),
            iconColor: AppColors.turfGreen,
            text: 'New order #1234 received',
            time: '5 min ago',
          ),
          const SizedBox(height: 12),
          _ActivityItem(
            icon: Icons.restaurant,
            iconBg: AppColors.amberFlame.withOpacity(0.15),
            iconColor: AppColors.amberFlame,
            text: 'Order #1230 started preparation',
            time: '15 min ago',
          ),
          const SizedBox(height: 12),
          _ActivityItem(
            icon: Icons.check_circle,
            iconBg: AppColors.merchantSuccess.withOpacity(0.15),
            iconColor: AppColors.merchantSuccess,
            text: 'Order #1226 delivered',
            time: '18 min ago',
          ),
        ],
      ),
    );
  }
}

class _ActivityItem extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String text;
  final String time;

  const _ActivityItem({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.text,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: iconBg,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: iconColor, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                text,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.evergreen,
                    ),
              ),
              const SizedBox(height: 2),
              Text(
                time,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.evergreen.withOpacity(0.6),
                      fontSize: 11,
                    ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _StaffQuickActions extends StatelessWidget {
  const _StaffQuickActions();

  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Quick Actions',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.evergreen,
                  fontWeight: AppTypography.bold,
                ),
          ),
          const SizedBox(height: 16),
          Column(
            children: [
              _QuickActionButton(
                icon: Icons.receipt_long,
                label: 'All Orders',
              ),
              const SizedBox(height: 12),
              _QuickActionButton(
                icon: Icons.restaurant_menu,
                label: 'View Menu',
              ),
              const SizedBox(height: 12),
              _QuickActionButton(
                icon: Icons.person,
                label: 'My Profile',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _QuickActionButton extends StatelessWidget {
  final IconData icon;
  final String label;

  const _QuickActionButton({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.porcelain.withOpacity(0.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: AppColors.turfGreen, size: 22),
          const SizedBox(width: 12),
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.evergreen,
                  fontWeight: AppTypography.semiBold,
                ),
          ),
        ],
      ),
    );
  }
}