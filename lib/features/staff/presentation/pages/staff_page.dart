import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_constants.dart';

class StaffPage extends ConsumerStatefulWidget {
  const StaffPage({super.key});

  @override
  ConsumerState<StaffPage> createState() => _StaffPageState();
}

class _StaffPageState extends ConsumerState<StaffPage> {
  final TextEditingController _searchController = TextEditingController();
  bool _showDeactivated = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.porcelain,
      floatingActionButton: FloatingActionButton(
        onPressed: _addStaff,
        backgroundColor: AppColors.turfGreen,
        child: const Icon(Icons.person_add, color: Colors.white),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildStatsCards(),
            const SizedBox(height: 16),
            _buildSearchBar(),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  _buildActiveStaffSection(),
                  const SizedBox(height: 16),
                  _buildPendingInvitationsSection(),
                  const SizedBox(height: 16),
                  _buildPasswordResetSection(),
                  const SizedBox(height: 16),
                  _buildDeactivatedStaffSection(),
                  const SizedBox(height: 16),
                  _buildRecentActivitySection(),
                  const SizedBox(height: 80),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsCards() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: _StatsCard(
              icon: Icons.groups,
              iconBg: AppColors.turfGreen.withOpacity(0.15),
              iconColor: AppColors.turfGreen,
              label: 'TOTAL ACTIVE STAFF',
              value: '5',
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _StatsCard(
              icon: Icons.online_prediction,
              iconBg: const Color(0xFF28A745).withOpacity(0.15),
              iconColor: const Color(0xFF28A745),
              label: 'CURRENTLY ONLINE',
              value: '3',
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _StatsCard(
              icon: Icons.mail_outline,
              iconBg: AppColors.amberFlame.withOpacity(0.15),
              iconColor: AppColors.amberFlame,
              label: 'PENDING INVITES',
              value: '2',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: AppColors.porcelain,
          borderRadius: BorderRadius.circular(12),
        ),
        child: TextField(
          controller: _searchController,
          decoration: InputDecoration(
            hintText: 'Search staff by name...',
            hintStyle: TextStyle(
              color: AppColors.evergreen.withOpacity(0.5),
            ),
            prefixIcon: Icon(
              Icons.search,
              color: AppColors.evergreen.withOpacity(0.5),
            ),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          ),
          onChanged: (value) => setState(() {}),
        ),
      ),
    );
  }

  Widget _buildActiveStaffSection() {
    final staff = [
      {
        'name': 'Maria Santos',
        'role': 'Server',
        'email': 'maria.santos@gotawee.ph',
        'phone': '+63 917 123 4567',
        'joined': 'Jan 15, 2025',
        'isOnline': true,
      },
      {
        'name': 'Juan Dela Cruz',
        'role': 'Server',
        'email': 'juan.delacruz@gotawee.ph',
        'phone': '+63 917 234 5678',
        'joined': 'Feb 1, 2025',
        'isOnline': true,
      },
      {
        'name': 'Ana Reyes',
        'role': 'Server',
        'email': 'ana.reyes@gotawee.ph',
        'phone': '+63 917 345 6789',
        'joined': 'Feb 10, 2025',
        'isOnline': true,
      },
      {
        'name': 'Carlos Mendoza',
        'role': 'Server',
        'email': 'carlos.mendoza@gotawee.ph',
        'phone': '+63 917 456 7890',
        'joined': 'Mar 5, 2025',
        'isOnline': false,
        'lastSeen': 'Last seen 5 hours ago',
      },
      {
        'name': 'Elena Torres',
        'role': 'Server',
        'email': 'elena.torres@gotawee.ph',
        'phone': '+63 917 567 8901',
        'joined': 'Mar 12, 2025',
        'isOnline': false,
        'lastSeen': 'Last seen yesterday',
      },
    ];

    return _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Active Staff (5)',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.evergreen,
                  fontWeight: AppTypography.bold,
                ),
          ),
          const SizedBox(height: 16),
          ...staff.map((s) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _StaffCard(staff: s),
              )),
        ],
      ),
    );
  }

  Widget _buildPendingInvitationsSection() {
    return _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Pending Invitations (2)',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.evergreen,
                        fontWeight: AppTypography.bold,
                      ),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton.icon(
                onPressed: _generateCode,
                icon: const Icon(Icons.add, size: 16),
                label: const Text('Generate'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.turfGreen,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _InviteCodeCard(
            code: 'GT-2026-A1B2C3',
            status: 'UNUSED',
            expiry: 'Expires in 6 days (Jan 12, 2026)',
            isExpiringSoon: false,
          ),
          const SizedBox(height: 12),
          _InviteCodeCard(
            code: 'GT-2026-D4E5F6',
            status: 'UNUSED',
            expiry: 'Expires in 1 day (Jan 7, 2026)',
            isExpiringSoon: true,
          ),
        ],
      ),
    );
  }

  Widget _buildPasswordResetSection() {
    return _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Password Reset Requests (1)',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.evergreen,
                  fontWeight: AppTypography.bold,
                ),
          ),
          const SizedBox(height: 16),
          _PasswordResetCard(
            name: 'Carlos Mendoza',
            role: 'Server',
            requestedTime: 'Requested 3 hours ago',
            reason: 'Reason: Forgot password',
          ),
        ],
      ),
    );
  }

  Widget _buildDeactivatedStaffSection() {
    return _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () => setState(() => _showDeactivated = !_showDeactivated),
            child: Row(
              children: [
                Icon(
                  _showDeactivated ? Icons.expand_more : Icons.chevron_right,
                  color: AppColors.evergreen,
                ),
                const SizedBox(width: 8),
                Text(
                  'Deactivated Staff ( 1 )',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.evergreen,
                        fontWeight: AppTypography.bold,
                      ),
                ),
              ],
            ),
          ),
          if (_showDeactivated) ...[
            const SizedBox(height: 16),
            _StaffCard(
              staff: {
                'name': 'Roberto Garcia',
                'role': 'Server',
                'email': 'roberto.garcia@gotawee.ph',
                'phone': '+63 917 678 9012',
                'joined': 'Dec 20, 2024',
                'isOnline': false,
                'isDeactivated': true,
                'deactivatedDate': 'Deactivated on Jan 3, 2026',
              },
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildRecentActivitySection() {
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
          const _ActivityItem(
            icon: Icons.login,
            iconBg: Color(0xFFE4F7EC),
            iconColor: AppColors.turfGreen,
            text: 'Maria Santos logged in',
            time: '2 hours ago',
          ),
          const SizedBox(height: 12),
          const _ActivityItem(
            icon: Icons.how_to_reg,
            iconBg: Color(0xFFE4F7EC),
            iconColor: AppColors.turfGreen,
            text: 'Elena Torres registered with code GT-2026-X7Y8Z9',
            time: '5 hours ago',
          ),
          const SizedBox(height: 12),
          const _ActivityItem(
            icon: Icons.logout,
            iconBg: Color(0xFFE9ECEF),
            iconColor: AppColors.statusOffline,
            text: 'Juan Dela Cruz logged out',
            time: 'Yesterday at 6:45 PM',
          ),
          const SizedBox(height: 12),
          const _ActivityItem(
            icon: Icons.block,
            iconBg: Color(0xFFFFE4E6),
            iconColor: AppColors.merchantDanger,
            text: 'Roberto Garcia was deactivated',
            time: 'Yesterday at 4:10 PM',
          ),
          const SizedBox(height: 12),
          const _ActivityItem(
            icon: Icons.vpn_key,
            iconBg: Color(0xFFFFF3D4),
            iconColor: AppColors.amberFlame,
            text: 'Carlos Mendoza requested password reset',
            time: 'Yesterday at 10:15 AM',
          ),
        ],
      ),
    );
  }

  void _addStaff() {}
  void _generateCode() {}
}

class _StatsCard extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String label;
  final String value;

  const _StatsCard({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.porcelain.withOpacity(0.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: iconColor, size: 24),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.evergreen.withOpacity(0.6),
                  fontSize: 10,
                ),
            textAlign: TextAlign.center,
            maxLines: 2,
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: AppColors.evergreen,
                  fontWeight: AppTypography.bold,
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
      padding: const EdgeInsets.all(16),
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

class _StaffCard extends StatelessWidget {
  final Map<String, dynamic> staff;

  const _StaffCard({required this.staff});

  @override
  Widget build(BuildContext context) {
    final isOnline = staff['isOnline'] ?? false;
    final isDeactivated = staff['isDeactivated'] ?? false;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.porcelain.withOpacity(0.3),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: AppColors.turfGreen,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.person, color: Colors.white, size: 28),
          ),
          const SizedBox(width: 12),
          Expanded(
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
                            staff['name'],
                            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                  color: AppColors.evergreen,
                                  fontWeight: AppTypography.bold,
                                ),
                          ),
                          Text(
                            staff['role'],
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: AppColors.evergreen.withOpacity(0.6),
                                ),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: isDeactivated
                                ? AppColors.statusOffline.withOpacity(0.15)
                                : isOnline
                                    ? AppColors.merchantSuccess.withOpacity(0.15)
                                    : AppColors.statusOffline.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 6,
                                height: 6,
                                decoration: BoxDecoration(
                                  color: isDeactivated
                                      ? AppColors.statusOffline
                                      : isOnline
                                          ? AppColors.merchantSuccess
                                          : AppColors.statusOffline,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                isDeactivated
                                    ? 'DEACTIVATED'
                                    : isOnline
                                        ? 'ONLINE'
                                        : 'OFFLINE',
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: isDeactivated
                                          ? AppColors.statusOffline
                                          : isOnline
                                              ? AppColors.merchantSuccess
                                              : AppColors.statusOffline,
                                      fontWeight: AppTypography.bold,
                                      fontSize: 10,
                                    ),
                              ),
                            ],
                          ),
                        ),
                        if (staff['lastSeen'] != null || staff['deactivatedDate'] != null) ...[
                          const SizedBox(height: 4),
                          Text(
                            staff['deactivatedDate'] ?? staff['lastSeen'] ?? '',
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: AppColors.evergreen.withOpacity(0.5),
                                  fontSize: 10,
                                ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _DetailRow(icon: Icons.email, text: staff['email']),
                const SizedBox(height: 6),
                _DetailRow(icon: Icons.phone, text: staff['phone']),
                const SizedBox(height: 6),
                _DetailRow(icon: Icons.calendar_today, text: 'Joined: ${staff['joined']}'),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.visibility, size: 16),
                        label: const Text('View'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.turfGreen,
                          side: BorderSide(color: AppColors.turfGreen.withOpacity(0.3)),
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {},
                        icon: Icon(
                          isDeactivated ? Icons.check_circle : Icons.block,
                          size: 16,
                        ),
                        label: Text(isDeactivated ? 'Reactivate' : 'Deactivate'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: isDeactivated ? AppColors.merchantSuccess : AppColors.merchantDanger,
                          side: BorderSide(
                            color: isDeactivated
                                ? AppColors.merchantSuccess.withOpacity(0.3)
                                : AppColors.merchantDanger.withOpacity(0.3),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const _DetailRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 14, color: AppColors.evergreen.withOpacity(0.5)),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.evergreen.withOpacity(0.7),
                  fontSize: 12,
                ),
          ),
        ),
      ],
    );
  }
}

class _InviteCodeCard extends StatelessWidget {
  final String code;
  final String status;
  final String expiry;
  final bool isExpiringSoon;

  const _InviteCodeCard({
    required this.code,
    required this.status,
    required this.expiry,
    required this.isExpiringSoon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.porcelain.withOpacity(0.3),
        borderRadius: BorderRadius.circular(12),
        border: isExpiringSoon
            ? Border.all(color: AppColors.amberFlame.withOpacity(0.5), width: 2)
            : null,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  code,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.evergreen,
                        fontWeight: AppTypography.bold,
                        fontFamily: 'monospace',
                      ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: AppColors.amberFlame.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        status,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.amberFlame,
                              fontWeight: AppTypography.bold,
                              fontSize: 10,
                            ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        expiry,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: isExpiringSoon ? AppColors.amberFlame : AppColors.evergreen.withOpacity(0.6),
                              fontSize: 11,
                            ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.content_copy, size: 20),
            color: AppColors.turfGreen,
            style: IconButton.styleFrom(
              backgroundColor: AppColors.turfGreen.withOpacity(0.1),
            ),
          ),
          const SizedBox(width: 8),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.delete_outline, size: 20),
            color: AppColors.merchantDanger,
            style: IconButton.styleFrom(
              backgroundColor: AppColors.merchantDanger.withOpacity(0.1),
            ),
          ),
        ],
      ),
    );
  }
}

class _PasswordResetCard extends StatelessWidget {
  final String name;
  final String role;
  final String requestedTime;
  final String reason;

  const _PasswordResetCard({
    required this.name,
    required this.role,
    required this.requestedTime,
    required this.reason,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.porcelain.withOpacity(0.3),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.turfGreen.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.person, color: AppColors.turfGreen, size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: AppColors.evergreen,
                            fontWeight: AppTypography.bold,
                          ),
                    ),
                    Text(
                      role,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.evergreen.withOpacity(0.6),
                          ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Icon(Icons.schedule, size: 14, color: AppColors.evergreen.withOpacity(0.5)),
              const SizedBox(width: 6),
              Text(
                requestedTime,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.evergreen.withOpacity(0.7),
                      fontSize: 12,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            reason,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.evergreen.withOpacity(0.7),
                  fontSize: 12,
                  fontStyle: FontStyle.italic,
                ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.check_circle, size: 18),
                  label: const Text('Approve'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.merchantSuccess,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.cancel, size: 18),
                  label: const Text('Deny'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.merchantDanger,
                    side: BorderSide(color: AppColors.merchantDanger.withOpacity(0.3)),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
            ],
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
