import 'package:flutter/material.dart';

void main() {
  runApp(const AlMaaqelPortalApp());
}

class AlMaaqelPortalApp extends StatelessWidget {
  const AlMaaqelPortalApp({super.key});

  static const Color navyPrimary = Color(0xFF0B1F3A);
  static const Color goldAccent = Color(0xFFC89D3C);
  static const Color bgSoftWhite = Color(0xFFF8F9FC);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'بوابة جامعة المعقل',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: navyPrimary,
          primary: navyPrimary,
          secondary: goldAccent,
          surface: bgSoftWhite,
        ),
        scaffoldBackgroundColor: bgSoftWhite,
        appBarTheme: const AppBarTheme(
          backgroundColor: navyPrimary,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
        ),
      ),
      home: const RoleSelectionScreen(),
    );
  }
}

enum UserRole {
  student('الطالب', 'الخدمات الأكاديمية، الجداول، والنتائج'),
  professor('الأستاذ', 'إدارة المحاضرات، الحضور، والدرجات'),
  employee('الموظف', 'المعاملات الإدارية، الشؤون، والمراسلات');

  final String label;
  final String subtitle;
  const UserRole(this.label, this.subtitle);
}

class RoleSelectionScreen extends StatefulWidget {
  const RoleSelectionScreen({super.key});

  @override
  State<RoleSelectionScreen> createState() => _RoleSelectionScreenState();
}

class _RoleSelectionScreenState extends State<RoleSelectionScreen> {
  UserRole selectedRole = UserRole.student;

  IconData _iconForRole(UserRole role) {
    switch (role) {
      case UserRole.student:
        return Icons.school_rounded;
      case UserRole.professor:
        return Icons.menu_book_rounded;
      case UserRole.employee:
        return Icons.badge_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'بوابة جامعة المعقل',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: AlMaaqelPortalApp.navyPrimary,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: AlMaaqelPortalApp.goldAccent,
                      width: 1.5,
                    ),
                  ),
                  child: const Column(
                    children: [
                      Icon(
                        Icons.account_balance_rounded,
                        size: 44,
                        color: AlMaaqelPortalApp.goldAccent,
                      ),
                      SizedBox(height: 10),
                      Text(
                        'جامعة المعقل — AMI University',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'اختر نوع الحساب للدخول إلى لوحة الخدمات',
                        style: TextStyle(
                          color: Color(0xFFE2E8F0),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                ...UserRole.values.map((role) {
                  final bool isSelected = selectedRole == role;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(16),
                      onTap: () => setState(() => selectedRole = role),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: isSelected
                                ? AlMaaqelPortalApp.goldAccent
                                : Colors.grey.shade300,
                            width: isSelected ? 2 : 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 24,
                              backgroundColor: isSelected
                                  ? AlMaaqelPortalApp.goldAccent.withOpacity(0.18)
                                  : AlMaaqelPortalApp.navyPrimary.withOpacity(0.08),
                              child: Icon(
                                _iconForRole(role),
                                color: isSelected
                                    ? AlMaaqelPortalApp.goldAccent
                                    : AlMaaqelPortalApp.navyPrimary,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    role.label,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: AlMaaqelPortalApp.navyPrimary,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    role.subtitle,
                                    style: TextStyle(
                                      fontSize: 12.5,
                                      color: Colors.grey.shade700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Radio<UserRole>(
                              value: role,
                              groupValue: selectedRole,
                              activeColor: AlMaaqelPortalApp.goldAccent,
                              onChanged: (val) {
                                if (val != null) {
                                  setState(() => selectedRole = val);
                                }
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
                const Spacer(),
                FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: AlMaaqelPortalApp.navyPrimary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => PortalDashboardScreen(role: selectedRole),
                      ),
                    );
                  },
                  icon: const Icon(
                    Icons.login_rounded,
                    color: AlMaaqelPortalApp.goldAccent,
                  ),
                  label: Text(
                    'الدخول كـ ${selectedRole.label}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class PortalDashboardScreen extends StatefulWidget {
  final UserRole role;
  const PortalDashboardScreen({super.key, required this.role});

  @override
  State<PortalDashboardScreen> createState() => _PortalDashboardScreenState();
}

class _PortalDashboardScreenState extends State<PortalDashboardScreen> {
  int currentIndex = 0;

  List> _servicesForRole(UserRole role) {
    switch (role) {
      case UserRole.student:
        return [
          {'title': 'الجدول الدراسي', 'icon': Icons.calendar_month_rounded},
          {'title': 'النتائج والدرجات', 'icon': Icons.grade_rounded},
          {'title': 'التسجيل والمواد', 'icon': Icons.assignment_turned_in_rounded},
          {'title': 'الهوية الجامعية', 'icon': Icons.badge_outlined},
          {'title': 'التعليم الإلكتروني', 'icon': Icons.laptop_mac_rounded},
          {'title': 'الدعم والإرشاد', 'icon': Icons.support_agent_rounded},
        ];
      case UserRole.professor:
        return [
          {'title': 'جدول المحاضرات', 'icon': Icons.event_note_rounded},
          {'title': 'تسجيل الحضور', 'icon': Icons.how_to_reg_rounded},
          {'title': 'إدخال الدرجات', 'icon': Icons.edit_note_rounded},
          {'title': 'قوائم الطلبة', 'icon': Icons.groups_rounded},
          {'title': 'الملفات العلمية', 'icon': Icons.folder_copy_rounded},
          {'title': 'الإعلانات الأكاديمية', 'icon': Icons.campaign_rounded},
        ];
      case UserRole.employee:
        return [
          {'title': 'المعاملات الإدارية', 'icon': Icons.description_rounded},
          {'title': 'شؤون الطلبة', 'icon': Icons.people_alt_rounded},
          {'title': 'المراسلات الرسمية', 'icon': Icons.mark_email_read_rounded},
          {'title': 'الأرشيف والوثائق', 'icon': Icons.inventory_2_rounded},
          {'title': 'التقارير الدورية', 'icon': Icons.bar_chart_rounded},
          {'title': 'المواعيد والمراجعات', 'icon': Icons.schedule_rounded},
        ];
    }
  }

  @override
  Widget build(BuildContext context) {
    final services = _servicesForRole(widget.role);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text('لوحة ${widget.role.label} — جامعة المعقل'),
        ),
        body: currentIndex == 0
            ? Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: AlMaaqelPortalApp.goldAccent,
                          width: 1.2,
                        ),
                      ),
                      child: Row(
                        children: [
                          const CircleAvatar(
                            radius: 24,
                            backgroundColor: AlMaaqelPortalApp.navyPrimary,
                            child: Icon(
                              Icons.verified_user_rounded,
                              color: AlMaaqelPortalApp.goldAccent,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'مرحباً بكِ — حساب ${widget.role.label}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                    color: AlMaaqelPortalApp.navyPrimary,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  widget.role.subtitle,
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    color: Colors.grey.shade700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'الخدمات المتاحة',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AlMaaqelPortalApp.navyPrimary,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Expanded(
                      child: GridView.builder(
                        itemCount: services.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 1.15,
                        ),
                        itemBuilder: (context, index) {
                          final item = services[index];
                          return Card(
                            elevation: 0,
                            color: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                              side: BorderSide(color: Colors.grey.shade200),
                            ),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(16),
                              onTap: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('تم فتح خدمة: ${item['title']}'),
                                  ),
                                );
                              },
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    item['icon'] as IconData,
                                    size: 36,
                                    color: const Color(0xFF1E293B),
                                  ),
                                  const SizedBox(height: 10),
                                  Text(
                                    item['title'] as String,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: AlMaaqelPortalApp.navyPrimary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              )
            : Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.notifications_active_rounded,
                        size: 52,
                        color: AlMaaqelPortalApp.goldAccent,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'إشعارات ${widget.role.label}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AlMaaqelPortalApp.navyPrimary,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'لا توجد إشعارات جديدة حالياً في بوابة جامعة المعقل.',
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: currentIndex,
          onDestinationSelected: (idx) => setState(() => currentIndex = idx),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.dashboard_outlined),
              selectedIcon: Icon(Icons.dashboard_rounded),
              label: 'الخدمات',
            ),
            NavigationDestination(
              icon: Icon(Icons.notifications_outlined),
              selectedIcon: Icon(Icons.notifications_rounded),
              label: 'الإشعارات',
            ),
          ],
        ),
      ),
    );
  }
}
