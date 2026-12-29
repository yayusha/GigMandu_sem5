import 'package:gigman_du/theme/app_color.dart';
import 'package:gigman_du/widgets/popular_job_card.dart';
import 'package:gigman_du/widgets/recent_job_card.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _popularIndex = 0;
  final Set<String> _saved = {};

  void _toggle(String company) {
    setState(() {
      _saved.contains(company) ? _saved.remove(company) : _saved.add(company);
    });
  }

  RecentJobCard _recent(
    String company,
    String title,
    String mode,
    String posted,
  ) {
    return RecentJobCard(
      company: company,
      title: title,
      mode: mode,
      posted: posted,
      saved: _saved.contains(company),
      onBookmark: () => _toggle(company),
    );
  }

  @override
  Widget build(BuildContext context) {
    const popular = [
      (
        'Microsoft',
        'California, USA',
        'Graphic Designer',
        'Remote',
        '7 days ago',
      ),
      ('Google', 'New York, USA', 'UI/UX Designer', 'Hybrid', '3 days ago'),
      (
        'Daraz',
        'Kathmandu, Nepal',
        'Flutter Developer',
        'On-Site',
        '2 days ago',
      ),
    ];

    final active = _popularIndex % popular.length;

    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const CircleAvatar(
              radius: 28,
              backgroundImage: AssetImage('assets/images/headshot.png'),
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.notifications_none_rounded, size: 32),
            ),
          ],
        ),
        const SizedBox(height: 16),
        const Row(
          children: [
            Text('👋', style: TextStyle(fontSize: 48)),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Hello Aayusha,',
                    style: TextStyle(
                      fontFamily: 'serif',
                      fontSize: 20,
                      color: Colors.grey,
                    ),
                  ),
                  Text(
                    'Find Your Perfect Job.',
                    style: TextStyle(fontFamily: 'serif', fontSize: 24),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        TextField(
          readOnly: true,
          decoration: InputDecoration(
            hintText: 'Search for jobs',
            prefixIcon: const Icon(Icons.search_rounded),
            suffixIcon: const Icon(Icons.tune_rounded),
            filled: true,
            fillColor: const Color(0xFFECECEC),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        const SizedBox(height: 20),
        Wrap(
          spacing: 12,
          runSpacing: 8,
          children: [
            for (final mode in ['All', 'Remote', 'On-Site', 'Hybrid'])
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: mode == 'All' ? Colors.black : const Color(0xFFECECEC),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  mode,
                  style: TextStyle(
                    color: mode == 'All' ? Colors.white : Colors.black,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Popular Jobs',
              style: TextStyle(fontFamily: 'serif', fontSize: 20),
            ),
            TextButton(
              onPressed: () {},
              child: const Text(
                'See All',
                style: TextStyle(color: AppColor.primary),
              ),
            ),
          ],
        ),
        GestureDetector(
          onTap: () => setState(() => _popularIndex++),
          child: PopularJobCard(
            company: popular[active].$1,
            place: popular[active].$2,
            title: popular[active].$3,
            mode: popular[active].$4,
            posted: popular[active].$5,
            saved: _saved.contains(popular[active].$1),
            onBookmark: () => _toggle(popular[active].$1),
            dotCount: popular.length,
            activeDot: active,
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Recent Jobs',
              style: TextStyle(fontFamily: 'serif', fontSize: 20),
            ),
            TextButton(
              onPressed: () {},
              child: const Text(
                'See All',
                style: TextStyle(color: AppColor.primary),
              ),
            ),
          ],
        ),
        _recent('Spotify', 'Graphic Designer', 'Remote', '7 days ago'),
        _recent('eSewa', 'QA Engineer', 'On-Site', '1 day ago'),
        _recent('Leapfrog', 'Backend Developer', 'Hybrid', '5 days ago'),
      ],
    );
  }
}
