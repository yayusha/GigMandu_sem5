import 'package:material_ui/material_ui.dart';

class RecentJobCard extends StatelessWidget {
  const RecentJobCard({
    super.key,
    required this.company,
    required this.title,
    required this.mode,
    required this.posted,
    this.saved = false,
    this.onBookmark,
  });

  final String company;
  final String title;
  final String mode;
  final String posted;
  final bool saved;
  final VoidCallback? onBookmark;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFFF4F4F4),
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Image.asset(
          'assets/images/${company.toLowerCase()}.png',
          width: 44,
          height: 44,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) =>
              CircleAvatar(child: Text(company[0])),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text('$company, $mode\n$posted'),
        isThreeLine: true,
        trailing: IconButton(
          onPressed: onBookmark,
          icon: Icon(saved ? Icons.bookmark : Icons.bookmark_border),
        ),
      ),
    );
  }
}
