import 'package:car_rental_application/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_fonts.dart';
import '../../../core/constants/app_routes.dart';
import '../../../providers/auth_provider.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final user = authProvider.currentUser;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppbar(heading: "Profile"),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 24),

            /// Profile Header
            Column(
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundColor: AppColors.primary.withOpacity(0.2),
                  child: const Icon(
                    Icons.person,
                    size: 45,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  user?.name ?? 'Guest User',
                  style: AppFonts.text16_w500bRF.copyWith(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  user?.email ?? 'guest@example.com',
                  style: AppFonts.text16_w400bRC.copyWith(
                    fontSize: 14,
                    color: AppColors.greyText,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 32),

            /// Profile Options
            _buildSection([
              _buildProfileOption(
                icon: Icons.person_outline,
                title: 'Edit Profile',
                onTap: () {},
              ),
              _buildProfileOption(
                icon: Icons.settings_outlined,
                title: 'Settings',
                onTap: () {},
              ),
            ]),

            const SizedBox(height: 16),

            /// Help & Support
            _buildSection([
              _buildProfileOption(
                icon: Icons.help_outline,
                title: 'Help & Support',
                onTap: () {},
              ),
              _buildProfileOption(
                icon: Icons.info_outline,
                title: 'About',
                onTap: () {},
              ),
            ]),

            const SizedBox(height: 16),

            _buildSection([
              _buildProfileOption(
              icon: Icons.logout_rounded, 
              title: "Logout", 
              onTap: () async {
              await authProvider.logout();
              if (context.mounted) {
                Navigator.pushReplacementNamed(
                  context,
                  AppRoutes.login,
                );
              }
            },
            ),
            ])
          ],
        ),
      ),
    );
  }

  /// Reusable Section
  Widget _buildSection(List<Widget> children) {
  return ClipRRect(
    borderRadius: BorderRadius.circular(12),
    child: Material(
      color: AppColors.white,
      child: Column(
        children: List.generate(
          children.length,
          (index) => Column(
            children: [
              children[index],
              if (index != children.length - 1) _buildDivider(),
            ],
          ),
        ),
      ),
    ),
  );
}


  Widget _buildProfileOption({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: AppColors.greyText),
      title: Text(
        title,
        style: AppFonts.text16_w400bRC.copyWith(fontSize: 15),
      ),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        size: 16,
        color: AppColors.greyText,
      ),
      onTap: onTap,
    );
  }

  Widget _buildDivider() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Divider(height: 1, color: AppColors.dividerclr),
    );
  }
}
