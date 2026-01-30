import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami_application/core/colors_manager/colors_Manager.dart';
import 'package:islami_application/core/image_manager/image_manager.dart';
import 'package:islami_application/model/hadith_model.dart';

class HadithItem extends StatefulWidget {
  HadithItem({super.key, required this.index});
  int index;

  @override
  State<HadithItem> createState() => _HadithItemState();
}

class _HadithItemState extends State<HadithItem> {
  HadithModel? hadith;
  @override
  Widget build(BuildContext context) {
    if (hadith == null) loadHadith(widget.index);
    return Container(
      padding: REdgeInsets.only(top: 12, left: 12, right: 12),
      height: 618.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24.r),
        color: ColorsManager.gold,
        image: DecorationImage(
          image: AssetImage(ImageManager.hadith_Back_Ground),
        ),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Column(
            children: [
              Row(
                children: [
                  Image.asset(
                    ImageManager.leftcorner,
                    color: ColorsManager.black,
                  ),
                  Expanded(
                    child: Text(
                      hadith?.title ?? "",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20.sp,
                        fontFamily: "janna",
                        color: ColorsManager.black,
                      ),
                    ),
                  ),
                  Image.asset(
                    ImageManager.rightcorner,
                    color: ColorsManager.black,
                  ),
                ],
              ),

              Expanded(
                child: Text(
                  hadith?.content ?? '',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16.sp,
                    fontFamily: "janna",
                    color: ColorsManager.black,
                  ),
                ),
              ),
              Image.asset(
                ImageManager.footerMosque,
              ),
            ],
          ),
        ],
      ),
    );
  }

  void loadHadith(int index) async {
    String filePath = "assets/file/Hadeeth/h$index.txt";
    String fileContent = await rootBundle.loadString(filePath);
    List<String> hadithLines = fileContent.trim().split("\n");
    String tittle = hadithLines[0];
    hadithLines.remove(0);
    String content = hadithLines.join();
    hadith = HadithModel(title: tittle, content: content);
    setState(() {});
  }
}
