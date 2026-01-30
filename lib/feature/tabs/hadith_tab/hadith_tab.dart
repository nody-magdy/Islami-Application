
import 'package:carousel_slider_plus/carousel_slider_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami_application/core/image_manager/image_manager.dart';
import 'package:islami_application/feature/tabs/hadith_tab/hadith_item.dart';

class HadithTab extends StatelessWidget {
  const HadithTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(ImageManager.hadithImage),
            fit: BoxFit.fill
        ),
      ),
      child: Column(
          children: [
            SafeArea(
                child: Image.asset(ImageManager.islamiImage)),
            CarouselSlider(
              options: CarouselOptions(
                height: 618.h,
                viewportFraction: 0.8,
                enableInfiniteScroll: true,
                autoPlay:false,
                enlargeCenterPage: true,
              ),
              items:  List.generate(50,(index)=> index+1).map((i) {
                return Builder(
                  builder: (BuildContext context) {
                    return HadithItem(index: i,);
                  },
                );
              }).toList(),
            ),
          ]),
    );
  }

}
