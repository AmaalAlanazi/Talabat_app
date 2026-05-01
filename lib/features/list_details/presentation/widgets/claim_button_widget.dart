import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:sizer/sizer.dart';

class ClaimButtonWidget extends StatelessWidget {
  final bool isClaimed;

  const ClaimButtonWidget({
    super.key,
    required this.isClaimed,
  });

  @override
  Widget build(BuildContext context) {
    if (isClaimed) {
      return Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Color(0xffDCFCE7),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Color(0xff86EFAC)),
        ),
        child: Row(
          children: [
            Icon(Icons.group_outlined, color: Color(0xff16A34A)),
            Gap(10),
            Text(
              'You claimed this list',
              style: TextStyle(
                color: Color(0xff166534),
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      );
    }

    return GestureDetector(
      onTap: () {},
      child: Container(
        width: 100.sw,
        padding: EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          gradient: LinearGradient(
            colors: [Color(0xff4F46E5), Color(0xff7C3AED)],
          ),
        ),
        child: Row(
          mainAxisAlignment: .center,
          children: [
            Icon(Icons.group_outlined, color: Colors.white),
            Gap(10),
            Text(
              'Claim This List',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: .w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}