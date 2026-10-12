import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_auth/firebase_auth.dart';

// ── สีธีมหลัก (ตรงกับ home_page.dart) ──
const Color _pink = Color(0xFFE91E8C);
const Color _lightPink = Color(0xFFFCE4EC);
const Color _softPink = Color(0xFFF8BBD0);
const Color _deepPink = Color(0xFFC2185B);

// ── Key สำหรับ SharedPreferences ──
const String _kTutorialSeen = 'tutorial_seen_v5'; // อัปเดตเพื่อให้โชว์หน้าเทสต์ใหม่

// ── ข้อมูลแต่ละสไลด์ ──
class _TutorialStep {
  final String? imagePath; 
  final IconData? icon;
  final Color? iconColor;
  final Color? iconBg;
  final Widget? customWidget; // 🚨 เพิ่มตัวแปรสำหรับใส่ UI จำลอง
  final String title;
  final String description;

  const _TutorialStep({
    this.imagePath,
    this.icon,
    this.iconColor,
    this.iconBg,
    this.customWidget,
    required this.title,
    required this.description,
  });
}

// 🚨 ── สร้าง Widget ช่องค้นหาจำลอง (กดไม่ได้ โชว์อย่างเดียว) ──
class _MockSearchBar extends StatelessWidget {
  const _MockSearchBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      margin: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: _pink.withValues(alpha: 0.2),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          const SizedBox(width: 20),
          Text(
            "ค้นหาสถานที่...",
            style: TextStyle(color: Colors.pink[200], fontSize: 15),
          ),
          const Spacer(),
          const Icon(Icons.search_rounded, color: _pink),
          const SizedBox(width: 15),
        ],
      ),
    );
  }
}

// 🚨 ── Tutorial สำหรับ "สมาชิก (Member)" ──
const List<_TutorialStep> _memberSteps = [
  _TutorialStep(
    imagePath: 'assets/icons/toilet-paper-icon.png', 
    icon: Icons.map_rounded,
    iconColor: Colors.white,
    iconBg: _pink,
    title: "ยินดีต้อนรับสู่ Ton ni! 🎉",
    description: "แอปช่วยค้นหาสิ่งอำนวยความสะดวกใกล้ตัวคุณ\nไม่ว่าจะเป็นห้องน้ำ ถังขยะ ตู้กดน้ำ หรือร้านซักผ้า\nมาดูวิธีใช้งานกันเลยค่ะ",
  ),
  _TutorialStep(
    imagePath: 'assets/icons/menu_type.png', 
    icon: Icons.touch_app_rounded, iconColor: _deepPink, iconBg: _lightPink, 
    title: "🏷️ ตัวกรองหมวดหมู่",
    description: "ใต้ช่องค้นหา จะมีปุ่มตัวกรองหมวดหมู่\nสามารถกดเลือกเปิด/ปิดการแสดงผลแต่ละประเภทบนแผนที่\nพร้อมกันหลายอันได้อย่างอิสระค่ะ",
  ),
  _TutorialStep(
    customWidget: _MockSearchBar(), // 🚨 เรียกใช้ช่องค้นหาจำลองแทนรูปภาพ
    title: "🔍 ช่องค้นหาสถานที่",
    description: "พิมพ์ชื่อสถานที่ที่ต้องการ แล้วกดปุ่มแว่นขยาย\nเพื่อให้แผนที่เลื่อนไปยังสถานที่นั้นได้อย่างรวดเร็วค่ะ",
  ),
  _TutorialStep(
    imagePath: 'assets/icons/zoomin_zoomout.png', 
    icon: Icons.zoom_in_rounded, iconColor: _deepPink, iconBg: _lightPink,
    title: "🔍 การซูมแผนที่",
    description: "กดปุ่ม + และ - ที่มุมขวาล่างของจอ\nหรือใช้สองนิ้วกางและหุบบนหน้าจอเพื่อซูมดูแผนที่แบบชัดๆ ค่ะ",
  ),
  _TutorialStep(
    icon: Icons.my_location_rounded, iconColor: _deepPink, iconBg: _lightPink,
    title: "📍 ตำแหน่งปัจจุบัน",
    description: "หากเลื่อนแผนที่ไปไกล สามารถกดปุ่ม 'เป้าเล็ง'\nเพื่อให้แผนที่เด้งกลับมาหาตำแหน่งที่คุณอยู่ปัจจุบันได้ทันทีค่ะ",
  ),
  _TutorialStep(
    icon: Icons.add_location_alt_rounded, iconColor: Colors.white, iconBg: _pink,
    title: "📍 ปุ่มเพิ่มจุดสังเกต",
    description: "หากพบจุดบริการใหม่ สามารถกดเพื่อปักหมุดได้!\nเลื่อนเป้าหมายไปยังจุดที่ต้องการแล้วกด \"เล็งตรงนี้!\"",
  ),
  _TutorialStep(
    imagePath: 'assets/icons/pined.png', 
    icon: Icons.location_on_rounded, iconColor: Colors.white, iconBg: Color(0xFF26A69A),
    title: "📍 สีของหมุดบอกอะไร?",
    description: "สีหมุดจะแยกตามประเภทการใช้งานและสถานะ:\nเช่น 🩵 สีฟ้า (ห้องน้ำ) 💛 สีเหลือง (ถังขยะ)\nส่วน 🔴 หมุดแดง คือมีผู้แจ้งชำรุด/ปิดซ่อมแซมค่ะ",
  ),
  _TutorialStep(
    icon: Icons.layers_rounded, iconColor: _deepPink, iconBg: _lightPink, 
    title: "🗺️ การปรับมุมมอง",
    description: "กดปุ่ม 'แผ่นซ้อน' ที่ด้านล่าง\nเพื่อสลับประเภทแผนที่ระหว่างแบบปกติและแบบดาวเทียม\nให้เหมาะกับการใช้งานของคุณค่ะ",
  ),
  _TutorialStep(
    icon: Icons.person_rounded, iconColor: Colors.white, iconBg: Color(0xFF5C6BC0),
    title: "👤 ตั้งค่าโปรไฟล์",
    description: "กดไอคอน 'รูปคน' บนแถบด้านบนสุด\nเพื่อแก้ไขชื่อโปรไฟล์ของคุณให้เพื่อนๆ เห็นตอนที่คุณเพิ่มหมุดค่ะ",
  ),
];

// 🚨 ── Tutorial สำหรับ "ผู้เยี่ยมชม (Guest)" ──
const List<_TutorialStep> _guestSteps = [
  _TutorialStep(
    imagePath: 'assets/icons/toilet-paper-icon.png', 
    icon: Icons.map_rounded,
    iconColor: Colors.white,
    iconBg: _pink,
    title: "สวัสดีผู้เยี่ยมชม! 🗺️", 
    description: "แอปช่วยค้นหาสิ่งอำนวยความสะดวกใกล้ตัวคุณ\nมาดูวิธีใช้งานเบื้องต้นกันเลยค่ะ\n(หากต้องการปักหมุดหรือรีวิว กรุณาเข้าสู่ระบบนะคะ)",
  ),
  _TutorialStep(
    imagePath: 'assets/icons/menu_type.png', 
    icon: Icons.touch_app_rounded, iconColor: _deepPink, iconBg: _lightPink, 
    title: "🏷️ ตัวกรองหมวดหมู่",
    description: "ใต้ช่องค้นหา จะมีปุ่มตัวกรองหมวดหมู่\nสามารถกดเลือกเปิด/ปิดการแสดงผลแต่ละประเภทบนแผนที่\nพร้อมกันหลายอันได้อย่างอิสระค่ะ",
  ),
  _TutorialStep(
    customWidget: _MockSearchBar(), // 🚨 เรียกใช้ช่องค้นหาจำลองแทนรูปภาพ
    title: "🔍 ช่องค้นหาสถานที่",
    description: "พิมพ์ชื่อสถานที่ที่ต้องการ แล้วกดปุ่มแว่นขยาย\nเพื่อให้แผนที่เลื่อนไปยังสถานที่นั้นได้อย่างรวดเร็วค่ะ",
  ),
  _TutorialStep(
    imagePath: 'assets/icons/zoomin_zoomout.png', 
    icon: Icons.zoom_in_rounded, iconColor: _deepPink, iconBg: _lightPink,
    title: "🔍 การซูมแผนที่",
    description: "กดปุ่ม + และ - ที่มุมขวาล่างของจอ\nหรือใช้สองนิ้วกางและหุบบนหน้าจอเพื่อซูมดูแผนที่แบบชัดๆ ค่ะ",
  ),
  _TutorialStep(
    icon: Icons.my_location_rounded, iconColor: _deepPink, iconBg: _lightPink,
    title: "📍 ตำแหน่งปัจจุบัน",
    description: "หากเลื่อนแผนที่ไปไกล สามารถกดปุ่ม 'เป้าเล็ง'\nเพื่อให้แผนที่เด้งกลับมาหาตำแหน่งที่คุณอยู่ปัจจุบันได้ทันทีค่ะ",
  ),
  _TutorialStep(
    imagePath: 'assets/icons/pined.png', 
    icon: Icons.location_on_rounded, iconColor: Colors.white, iconBg: Color(0xFF26A69A),
    title: "📍 สีของหมุดบอกอะไร?",
    description: "สีหมุดจะแยกตามประเภทการใช้งานและสถานะ:\nเช่น 🩵 สีฟ้า (ห้องน้ำ) 💛 สีเหลือง (ถังขยะ)\nส่วน 🔴 หมุดแดง คือมีผู้แจ้งชำรุด/ปิดซ่อมแซมค่ะ",
  ),
  _TutorialStep(
    icon: Icons.layers_rounded, iconColor: _deepPink, iconBg: _lightPink, 
    title: "🗺️ การปรับมุมมอง",
    description: "กดปุ่ม 'แผ่นซ้อน' ที่ด้านล่าง\nเพื่อสลับประเภทแผนที่ระหว่างแบบปกติและแบบดาวเทียม\nให้เหมาะกับการใช้งานของคุณค่ะ",
  ),
];


/// จะแสดง Dialog เฉพาะครั้งแรกที่ผู้ใช้เปิดแอป
Future<void> showTutorialIfNeeded(BuildContext context) async {
  final prefs = await SharedPreferences.getInstance();
  
  final user = FirebaseAuth.instance.currentUser;
  final bool isGuest = user == null; 
  final String uid = user?.uid ?? 'guest';
  
  final String prefsKey = '${_kTutorialSeen}_$uid';

  final bool alreadySeen = prefs.getBool(prefsKey) ?? false; 
  if (alreadySeen) return; 

  await Future.delayed(Duration.zero);

  if (!context.mounted) return;

  await showDialog(
    context: context,
    barrierDismissible: false,
    builder: (ctx) => _TutorialDialog(
      prefsKey: prefsKey, 
      isGuest: isGuest, 
    ), 
  );
}

// ── Widget Dialog หลัก ──
class _TutorialDialog extends StatefulWidget {
  final String prefsKey; 
  final bool isGuest; 
  
  const _TutorialDialog({required this.prefsKey, required this.isGuest});

  @override
  State<_TutorialDialog> createState() => _TutorialDialogState();
}

class _TutorialDialogState extends State<_TutorialDialog> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  
  late final List<_TutorialStep> _currentSteps;

  @override
  void initState() {
    super.initState();
    _currentSteps = widget.isGuest ? _guestSteps : _memberSteps;
  }

  Future<void> _markSeenAndClose() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(widget.prefsKey, true); 
    if (mounted) Navigator.of(context).pop();
  }

  void _nextPage() {
    if (_currentPage < _currentSteps.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    } else {
      _markSeenAndClose();
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isLastPage = _currentPage == _currentSteps.length - 1;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // ── Header gradient ──
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [_pink, _deepPink],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
            ),
            child: Row(
              children: [
                const Icon(Icons.help_outline_rounded,
                    color: Colors.white70, size: 20),
                const SizedBox(width: 8),
                const Expanded(
                  child: Text(
                    "วิธีใช้งาน Hero Map",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: _markSeenAndClose,
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.white70,
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: const Text(
                    "ข้าม",
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
          ),

          // ── PageView เนื้อหา ──
          SizedBox(
            height: 340, 
            child: PageView.builder(
              controller: _pageController,
              itemCount: _currentSteps.length,
              onPageChanged: (i) => setState(() => _currentPage = i),
              itemBuilder: (ctx, index) {
                final step = _currentSteps[index];
                return Padding(
                  padding: const EdgeInsets.fromLTRB(28, 24, 28, 12),
                  child: Column(
                    children: [
                      // ── เลือกว่าจะโชว์อะไร (UI จำลอง / รูป / ไอคอน) ──
                      if (step.customWidget != null)
                        Container(
                          height: 100,
                          alignment: Alignment.center,
                          child: step.customWidget!,
                        )
                      else if (step.imagePath != null && step.imagePath!.isNotEmpty)
                        Container(
                          height: 100, 
                          width: double.infinity,
                          alignment: Alignment.center,
                          child: Image.asset(
                            step.imagePath!,
                            fit: BoxFit.contain,
                            errorBuilder: (context, error, stackTrace) => _buildFallbackIcon(step),
                          ),
                        )
                      else
                        _buildFallbackIcon(step),
                        
                      const SizedBox(height: 20),

                      // ── ชื่อสไลด์ ──
                      Text(
                        step.title,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          color: _deepPink,
                        ),
                      ),
                      const SizedBox(height: 12),

                      // ── คำอธิบาย ──
                      Text(
                        step.description,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[700],
                          height: 1.6,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          // ── Dot Indicators ──
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(_currentSteps.length, (i) {
              final bool active = i == _currentPage;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: active ? 20 : 7,
                height: 7,
                decoration: BoxDecoration(
                  color: active ? _pink : _softPink,
                  borderRadius: BorderRadius.circular(10),
                ),
              );
            }),
          ),

          const SizedBox(height: 20),

          // ── ปุ่มล่าง ──
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
            child: Row(
              children: [
                if (_currentPage > 0)
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        _pageController.previousPage(
                          duration: const Duration(milliseconds: 350),
                          curve: Curves.easeInOut,
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: _deepPink,
                        side: const BorderSide(color: _softPink, width: 1.5),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14)),
                        padding: const EdgeInsets.symmetric(vertical: 13),
                      ),
                      child: const Text("◀  ก่อนหน้า",
                          style: TextStyle(fontWeight: FontWeight.w600)),
                    ),
                  ),

                if (_currentPage > 0) const SizedBox(width: 12),

                Expanded(
                  flex: 2,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [_pink, _deepPink],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ),
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: _pink.withValues(alpha: 0.4),
                          blurRadius: 12,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: ElevatedButton(
                      onPressed: _nextPage,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14)),
                        padding: const EdgeInsets.symmetric(vertical: 13),
                      ),
                      child: Text(
                        isLastPage ? "🎉 เข้าใจแล้ว!" : "ถัดไป  ▶",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFallbackIcon(_TutorialStep step) {
    return Container(
      width: 72,
      height: 72,
      alignment: Alignment.center, // จัดให้อยู่ตรงกลาง
      decoration: BoxDecoration(
        color: step.iconBg ?? _pink,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: (step.iconBg ?? _pink).withValues(alpha: 0.35),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Icon(step.icon ?? Icons.info_outline_rounded, color: step.iconColor ?? Colors.white, size: 36),
    );
  }
}