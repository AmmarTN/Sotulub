import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AdaptiveSwitcher extends StatefulWidget {
  const AdaptiveSwitcher({super.key, required this.initiallyChecked, required this.onCheckedChanged});

  final bool initiallyChecked;
  final ValueChanged<bool> onCheckedChanged;

  @override
  State<AdaptiveSwitcher> createState() => _AdaptiveSwitcherState();
}

class _AdaptiveSwitcherState extends State<AdaptiveSwitcher> with SingleTickerProviderStateMixin {
  late bool _isChecked;
  late AnimationController _animationController;
  late Animation<double> _positionAnimation;

  @override
  void initState() {
    super.initState();
    _isChecked = widget.initiallyChecked;
    _animationController = AnimationController(duration: const Duration(milliseconds: 200), vsync: this);
    _positionAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _animationController, curve: Curves.easeInOut));
    if (_isChecked) {
      _animationController.value = 1.0;
    }
  }

  @override
  void didUpdateWidget(covariant AdaptiveSwitcher oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initiallyChecked != _isChecked) {
      _isChecked = widget.initiallyChecked;
      if (_isChecked) {
        _animationController.forward();
      } else {
        _animationController.reverse();
      }
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _handleTap() {
    setState(() => _isChecked = !_isChecked);
    if (_isChecked) {
      _animationController.forward();
    } else {
      _animationController.reverse();
    }
    widget.onCheckedChanged(_isChecked);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _handleTap,
      child: AnimatedBuilder(
        animation: _positionAnimation,
        builder: (context, child) {
          return Container(
            width: 48.w,
            height: 28.h,
            decoration: BoxDecoration(
              color: Color.lerp(Color(0xFFD9DDE4), Color(0xFFE29935), _positionAnimation.value),
              borderRadius: BorderRadius.circular(100.r),
              border: Border.all(color: _isChecked ? Colors.transparent : Color(0xFFD9DDE4), width: 1),
            ),
            child: Stack(
              children: [
                Positioned(
                  left: _positionAnimation.value * 20.w + 2.w,
                  top: 1.5.h,
                  child: Container(
                    width: 23.w,
                    height: 23.h,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: Offset(0, 2))],
                    ),
                    child: Center(
                      child: Container(
                        width: 8.w,
                        height: 8.h,
                        decoration: BoxDecoration(
                          color: Color.lerp(Color(0xFFD9DDE4), Color(0xFFE29935), _positionAnimation.value),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
