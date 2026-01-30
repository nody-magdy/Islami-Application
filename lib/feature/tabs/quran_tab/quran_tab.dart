
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami_application/core/colors_manager/colors_Manager.dart';
import 'package:islami_application/core/image_manager/image_manager.dart';
import 'package:islami_application/core/text_manager/text_manager.dart';
import 'package:islami_application/feature/tabs/quran_tab/custom_container.dart';
import 'package:islami_application/feature/tabs/quran_tab/most_recent_list.dart';
import 'package:islami_application/model/sura_model.dart';
import 'package:islami_application/feature/tabs/quran_tab/sura_item.dart';





class QuranTab extends StatefulWidget {
  QuranTab({super.key});

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  List<SuraModel>  filteredList = SuraModel.suras;
  GlobalKey< MostRecentListState> mostRecentKey=GlobalKey<MostRecentListState>();
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(ImageManager.quranImage),
            fit: BoxFit.cover,
          )
      ),
      child: Padding(
        padding: REdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SafeArea(child:
            Align(
                alignment: Alignment.center,
                child: Image.asset(ImageManager.islamiImage))),
            TextField(
              style: TextStyle(
                fontWeight: FontWeight.w700,fontFamily: "Janna",
                fontSize: 16.sp,color: ColorsManager.lightGold
              ),
              decoration: InputDecoration(
                  hintText: TextManager.suraName,
                  prefixIcon: ImageIcon(AssetImage(IconsManager.quran))
              ),
              onChanged: (text) {
                SearchByName(text);
              },
            ),
            SizedBox(height: 20.h,),

            SizedBox(height: 10.w,),
            MostRecentList(key: mostRecentKey,),
            SizedBox(height: 10.h,),
            Text(TextManager.surasList, textAlign: TextAlign.start,
                style: TextTheme
                    .of(context)
                    .bodySmall),
            Expanded(
              child: ListView.separated(
                  padding: EdgeInsets.zero,
                  scrollDirection: Axis.vertical,
                  itemBuilder: (context, index) =>
                      SuraItem(suraModel: filteredList[index],mostRecentKey:mostRecentKey),
                  separatorBuilder: (context, index) => CustomContainer(),
                  itemCount: filteredList.length),
            )
          ],
        ),
      ),

    );
  }

  void SearchByName(String searchKey) {
    if (searchKey
        .isEmpty) {
      filteredList = SuraModel.suras;
    } else {
      filteredList = SuraModel.suras.where((sura) {
        return sura.suraNameAr.contains(searchKey) ||
            sura.suraNameEn.toLowerCase().contains(searchKey.toLowerCase());
      }).toList();
    }

    setState(() {});
  }
}

