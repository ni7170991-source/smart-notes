import 'package:flutter/material.dart';
class ToggleIconWidget extends StatelessWidget {
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

   ToggleIconWidget({super.key, required this.icon, required this.isSelected, required this.onTap });

  @override
  Widget build(BuildContext context) {
    // الحصول على عرض الشاشة
    double screenWidth = MediaQuery.of(context).size.width;

    // تحديد حجم الودجت كنسبة من عرض الشاشة (مثلاً 15% من العرض)
    double widgetSize = screenWidth * 0.13;
    return InkWell(
      onTap:onTap ,
        child: Container(

          width: widgetSize,
          height: widgetSize,
          alignment: Alignment.center,
          // padding: EdgeInsets.all(widgetSize*0.25),
          decoration: BoxDecoration(
            color: isSelected ? Colors.white : null ,  // خلفية بيضاء فقط للمختارة
            shape: BoxShape.circle,

          ),
          child: Center(
            child: FractionallySizedBox(
              widthFactor: 0.6, // الأيقونة تأخذ 60% من حجم الدائرة
              heightFactor: 0.6,
              child: FittedBox(
                child: Icon(
                  icon,
                  color: isSelected ? const Color(0xFF6366F1) : Colors.grey,
                ),
              ),
          ),
        ),
        ),
    );
  }
}
