import 'package:flutter/cupertino.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoApp(
      debugShowCheckedModeBanner: false,
      home: ClassesScreen(),
    );
  }
}

class ClassesScreen extends StatelessWidget {
  const ClassesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      child: CustomScrollView(
        slivers: [
          CupertinoSliverNavigationBar(
            largeTitle: const Text('Classes'),
            trailing: CupertinoButton(
              padding: EdgeInsets.zero,
              onPressed: () {},
              child: const Text('Edit'),
            ),
          ),
          SliverList(
            delegate: SliverChildListDelegate(
              const [
                ClassRow(
                  name: 'Chemistry',
                  grade: '89%',
                  icon: CupertinoIcons.lab_flask,
                  color: CupertinoColors.systemGreen,
                ),
                ClassRow(
                  name: 'English',
                  grade: '95%',
                  icon: CupertinoIcons.book,
                  color: CupertinoColors.systemRed,
                ),
                ClassRow(
                  name: 'Geometry',
                  grade: '91%',
                  icon: CupertinoIcons.triangle,
                  color: CupertinoColors.systemPurple,
                ),
                ClassRow(
                  name: 'History',
                  grade: '87%',
                  icon: CupertinoIcons.building_2_fill,
                  color: CupertinoColors.systemOrange,
                ),
                ClassRow(
                  name: 'Economics',
                  grade: '93%',
                  icon: CupertinoIcons.chart_bar_fill,
                  color: CupertinoColors.systemPink,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ClassRow extends StatelessWidget {
  final String name;
  final String grade;
  final IconData icon;
  final Color color;

  const ClassRow({
    super.key,
    required this.name,
    required this.grade,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: CupertinoColors.systemBackground,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: CupertinoColors.systemGrey.withValues(alpha: 0.15),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              name,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Text(
            grade,
            style: const TextStyle(
              fontSize: 16,
              color: CupertinoColors.systemGrey,
            ),
          ),
        ],
      ),
    );
  }
}
  