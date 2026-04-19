import 'package:flutter/material.dart';

class CategoryCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  const CategoryCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final dpi = MediaQuery.of(context).devicePixelRatio * 160;
    final isLowDpi = dpi <= 360;
    // Colors used in screenshot-like style
    final borderColor = Colors.grey.shade400;
    final subtitleColor = Colors.grey.shade600;
    final titleStyle = Theme.of(context).textTheme.titleLarge!.copyWith(
      fontWeight: FontWeight.w700,
    );
    final subtitleStyle = Theme.of(context).textTheme.bodyMedium!.copyWith(
      color: subtitleColor,
    );

    return Material(

      // Ink effect on tap
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.only(left: 12,top: 10,bottom: 10,right: 12),
          decoration: BoxDecoration(
            color: Theme.of(context).cardTheme.color,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: borderColor, width: 1),
            boxShadow: [
              // subtle shadow
              BoxShadow(
                color: Colors.black.withOpacity(0.03),
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // icon (top-left)

              Icon(icon, size: 28, color: Theme.of(context).iconTheme.color,),
              SizedBox(height: 5),

              Text(title,

                  style: titleStyle),
              const SizedBox(height: 6),
              // title


              Expanded(
                child: Text(
                  subtitle,
                  style: subtitleStyle,

                  maxLines: isLowDpi ? 1 : 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}