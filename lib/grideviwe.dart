import 'package:flutter/material.dart';

class MyGridScreen extends StatefulWidget {
  const MyGridScreen({super.key});

  @override
  State<MyGridScreen> createState() => _MyGridScreenState();
}

class _MyGridScreenState extends State<MyGridScreen> {
  String _searchQuery = '';
  final List<DashboardItem> _items = [
    DashboardItem(
      title: 'Smart Home',
      subtitle: '4 อุปกรณ์กำลังทำงาน',
      icon: Icons.home_max_rounded,
      gradient: const LinearGradient(
        colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      category: 'ควบคุม',
      details: 'ไฟห้องนั่งเล่น: เปิด\nเครื่องปรับอากาศ: 24°C\nประตูบ้าน: ล็อกอยู่',
    ),
    DashboardItem(
      title: 'สุขภาพ',
      subtitle: '8,450 ก้าววันนี้',
      icon: Icons.favorite_rounded,
      gradient: const LinearGradient(
        colors: [Color(0xFFEF4444), Color(0xFFF59E0B)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      category: 'ข้อมูลส่วนตัว',
      details: 'อัตราการเต้นหัวใจ: 72 bpm\nการนอนหลับ: 7.5 ชั่วโมง\nแคลอรี่ที่เผาผลาญ: 320 kcal',
    ),
    DashboardItem(
      title: 'เพลงโปรด',
      subtitle: 'กำลังเล่น: Lofi Chill',
      icon: Icons.music_note_rounded,
      gradient: const LinearGradient(
        colors: [Color(0xFF3B82F6), Color(0xFF06B6D4)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      category: 'ความบันเทิง',
      details: 'ศิลปิน: Chillhop Records\nระดับเสียง: 45%\nเพลย์ลิสต์ถัดไป: Acoustic Morning',
    ),
    DashboardItem(
      title: 'พื้นที่เก็บข้อมูล',
      subtitle: 'ใช้ไป 12.4 GB จาก 15 GB',
      icon: Icons.cloud_queue_rounded,
      gradient: const LinearGradient(
        colors: [Color(0xFFEC4899), Color(0xFF8B5CF6)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      category: 'ระบบ',
      details: 'รูปภาพ: 8.2 GB\nเอกสาร: 2.1 GB\nอื่นๆ: 2.1 GB',
    ),
    DashboardItem(
      title: 'งานที่ต้องทำ',
      subtitle: 'เหลืออีก 3 งานวันนี้',
      icon: Icons.check_circle_outline_rounded,
      gradient: const LinearGradient(
        colors: [Color(0xFF10B981), Color(0xFF3B82F6)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      category: 'การทำงาน',
      details: '- ประชุมทีมตอนบ่าย 2\n- ส่งรายงานผลการดำเนินงาน\n- ซื้อของเข้าบ้าน',
    ),
    DashboardItem(
      title: 'สถิติและการเงิน',
      subtitle: 'รายรับเพิ่มขึ้น +12%',
      icon: Icons.bar_chart_rounded,
      gradient: const LinearGradient(
        colors: [Color(0xFFF59E0B), Color(0xFFEF4444)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      category: 'การเงิน',
      details: 'รายรับเดือนนี้: 45,000 บาท\nรายจ่ายเดือนนี้: 28,000 บาท\nเป้าหมายการออม: 85% สำเร็จ',
    ),
    DashboardItem(
      title: 'ตั้งค่าระบบ',
      subtitle: 'ปรับแต่งและโปรไฟล์',
      icon: Icons.settings_rounded,
      gradient: const LinearGradient(
        colors: [Color(0xFF6B7280), Color(0xFF4B5563)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      category: 'ระบบ',
      details: 'เวอร์ชันแอป: 1.0.0\nภาษา: ภาษาไทย\nโหมดหน้าจอ: สว่าง',
    ),
    DashboardItem(
      title: 'การแจ้งเตือน',
      subtitle: '5 รายการใหม่',
      icon: Icons.notifications_rounded,
      gradient: const LinearGradient(
        colors: [Color(0xFF8B5CF6), Color(0xFFEC4899)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      category: 'ระบบ',
      details: '- บัญชีของคุณเข้าสู่ระบบจากเครื่องใหม่\n- อัปเดตแอปพลิเคชันพร้อมใช้งาน\n- เพื่อนส่งคำขอหาคุณ',
    ),
  ];

  void _showItemDetails(BuildContext context, DashboardItem item) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24.0)),
          ),
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12.0),
                    decoration: BoxDecoration(
                      gradient: item.gradient,
                      borderRadius: BorderRadius.circular(16.0),
                    ),
                    child: Icon(item.icon, color: Colors.white, size: 28),
                  ),
                  const SizedBox(width: 16.0),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.category.toUpperCase(),
                          style: TextStyle(
                            fontSize: 12.0,
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).primaryColor,
                            letterSpacing: 1.2,
                          ),
                        ),
                        Text(
                          item.title,
                          style: const TextStyle(
                            fontSize: 20.0,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1F2937),
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close_rounded),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const Divider(height: 32.0, thickness: 1),
              const Text(
                'รายละเอียดข้อมูล',
                style: TextStyle(
                  fontSize: 16.0,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF4B5563),
                ),
              ),
              const SizedBox(height: 12.0),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F4F6),
                  borderRadius: BorderRadius.circular(12.0),
                ),
                child: Text(
                  item.details,
                  style: const TextStyle(
                    fontSize: 15.0,
                    height: 1.5,
                    color: Color(0xFF1F2937),
                  ),
                ),
              ),
              const SizedBox(height: 24.0),
              SizedBox(
                width: double.infinity,
                height: 50.0,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1F2937),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    elevation: 0,
                  ),
                  child: const Text('ตกลง', style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredItems = _items.where((item) {
      return item.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          item.subtitle.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          item.category.toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SafeArea(
        child: Column(
          children: [
            // Top App Bar/Header Custom Section
            Padding(
              padding: const EdgeInsets.fromLTRB(20.0, 20.0, 20.0, 10.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'ยินดีต้อนรับกลับมา 👋',
                        style: TextStyle(
                          fontSize: 14.0,
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 4.0),
                      const Text(
                        'แดชบอร์ดของฉัน',
                        style: TextStyle(
                          fontSize: 26.0,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                    ],
                  ),
                  Stack(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 10,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: IconButton(
                          icon: const Icon(Icons.notifications_none_rounded, color: Color(0xFF0F172A), size: 26),
                          onPressed: () {},
                        ),
                      ),
                      Positioned(
                        right: 8,
                        top: 8,
                        child: Container(
                          width: 10,
                          height: 10,
                          decoration: const BoxDecoration(
                            color: Color(0xFFEF4444),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Search Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16.0),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.03),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: TextField(
                  onChanged: (value) {
                    setState(() {
                      _searchQuery = value;
                    });
                  },
                  decoration: InputDecoration(
                    hintText: 'ค้นหาฟังก์ชันหรือสถานะ...',
                    hintStyle: TextStyle(color: Colors.grey[400], fontSize: 15.0),
                    prefixIcon: const Icon(Icons.search_rounded, color: Color(0xFF64748B)),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(vertical: 14.0),
                  ),
                ),
              ),
            ),

            // Grid Content
            Expanded(
              child: filteredItems.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.search_off_rounded, size: 64, color: Colors.grey[400]),
                          const SizedBox(height: 16),
                          Text(
                            'ไม่พบข้อมูลที่ค้นหา',
                            style: TextStyle(fontSize: 16, color: Colors.grey[600], fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                    )
                  : GridView.builder(
                      padding: const EdgeInsets.fromLTRB(20.0, 8.0, 20.0, 20.0),
                      itemCount: filteredItems.length,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 16.0,
                        mainAxisSpacing: 16.0,
                        childAspectRatio: 1.05,
                      ),
                      itemBuilder: (BuildContext context, int index) {
                        final item = filteredItems[index];
                        return Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: () => _showItemDetails(context, item),
                            borderRadius: BorderRadius.circular(24.0),
                            child: Container(
                              decoration: BoxDecoration(
                                gradient: item.gradient,
                                borderRadius: BorderRadius.circular(24.0),
                                boxShadow: [
                                  BoxShadow(
                                    color: item.gradient.colors.first.withOpacity(0.3),
                                    blurRadius: 12,
                                    offset: const Offset(0, 6),
                                  ),
                                ],
                              ),
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(8.0),
                                        decoration: BoxDecoration(
                                          color: Colors.white.withOpacity(0.2),
                                          borderRadius: BorderRadius.circular(12.0),
                                        ),
                                        child: Icon(
                                          item.icon,
                                          color: Colors.white,
                                          size: 22,
                                        ),
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                                        decoration: BoxDecoration(
                                          color: Colors.white.withOpacity(0.15),
                                          borderRadius: BorderRadius.circular(8.0),
                                        ),
                                        child: Text(
                                          item.category,
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 10.0,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.title,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 16.0,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 4.0),
                                      Text(
                                        item.subtitle,
                                        style: TextStyle(
                                          color: Colors.white.withOpacity(0.85),
                                          fontSize: 11.5,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class DashboardItem {
  final String title;
  final String subtitle;
  final IconData icon;
  final Gradient gradient;
  final String category;
  final String details;

  DashboardItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.gradient,
    required this.category,
    required this.details,
  });
}

