import 'package:gigman_du/pages/login_page.dart';
import 'package:gigman_du/theme/app_color.dart';
import 'package:gigman_du/widgets/profile_card.dart';
import 'package:material_ui/material_ui.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text(
          'Profile',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 16),

        const Center(
          child: CircleAvatar(
            radius: 64,
            backgroundImage: AssetImage('assets/images/headshot.png'),
          ),
        ),
        const SizedBox(height: 14),
        const Text(
          'Aayusha Shrestha',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 24),

        const ProfileCard(
          icon: Icons.work_outline_rounded,
          title: 'Applied Jobs',
        ),
        const ProfileCard(
          icon: Icons.bookmark_border_rounded,
          title: 'Saved Jobs',
        ),
        const ProfileCard(
          icon: Icons.description_outlined,
          title: 'My Resume',
        ),
        const ProfileCard(icon: Icons.edit_outlined, title: 'Edit Profile'),
        const SizedBox(height: 8),
        ProfileCard(
          icon: Icons.logout_rounded,
          title: 'Logout',
          color: AppColor.error,
          onTap: () =>
              Navigator.of(context, rootNavigator: true).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const SignInPage()),
                (route) => false,
              ),
        ),
      ],
    );
  }
}
