import 'package:flutter/material.dart';

import '../../../core/image_manager/image_manager.dart';

class TimeTab extends StatelessWidget {
  const TimeTab({super.key});

  @override
  Widget build(BuildContext context) {
     return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(ImageManager.timeImage),
            fit: BoxFit.cover
        ),
      ),
    );
  }
}