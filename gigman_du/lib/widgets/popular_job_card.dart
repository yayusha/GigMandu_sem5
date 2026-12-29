import 'package:gigman_du/theme/app_color.dart';
import 'package:material_ui/material_ui.dart';

class PopularJobCard extends StatelessWidget {
  const PopularJobCard({
    super.key,
    required this.company,
    required this.place,
    required this.title,
    required this.mode,
    required this.posted,
    this.saved = false,
    this.onBookmark,
    this.dotCount = 0,
    this.activeDot = 0,
  });

  final String company;
  final String place;
  final String title;
  final String mode;
  final String posted;
  final bool saved;
  final VoidCallback? onBookmark;
  final int dotCount;
  final int activeDot;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: AppColor.disabledBorder),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Image.asset(
                  'assets/images/${company.toLowerCase()}.png',
                  width: 44,
                  height: 44,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) =>
                      CircleAvatar(child: Text(company[0])),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        company,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(place, style: const TextStyle(fontSize: 12)),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: onBookmark,
                  icon: Icon(saved ? Icons.bookmark : Icons.bookmark_border),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Chip(label: Text(mode)),
                const Spacer(),
                for (var i = 0; i < dotCount; i++)
                  Container(
                    width: 8,
                    height: 8,
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: i == activeDot
                          ? const Color(0xFFF2993F)
                          : const Color(0xFFE3E3E3),
                    ),
                  ),
                const Spacer(),
                Text(posted, style: const TextStyle(fontSize: 12)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
