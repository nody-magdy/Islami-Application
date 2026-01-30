
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami_application/core/colors_manager/colors_Manager.dart';
import 'package:islami_application/core/image_manager/image_manager.dart';
import 'package:islami_application/core/recent_prefs_manager/recent_prefs_manager.dart';
import 'package:islami_application/core/route_manager/route_manager.dart';
import 'package:islami_application/feature/tabs/quran_tab/most_recent_list.dart';
import 'package:islami_application/model/sura_detalis_agurments.dart';
import 'package:islami_application/model/sura_model.dart';

class MostRecent extends StatelessWidget {
   MostRecent({super.key,required this.suras,required this.mostRecentKey});
SuraModel suras;
GlobalKey<MostRecentListState> mostRecentKey;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap:(){
        PrefsManager.saveSouraIndex(suras.suraIndex);
        Navigator.pushNamed(context, RouteManager.sura,arguments: SuraDetalisAgurments(suras: suras, mostRecent: mostRecentKey));
      },
      child: Container(
        padding: REdgeInsets.symmetric(horizontal: 17,vertical: 12),
        decoration: BoxDecoration(
         borderRadius: BorderRadius.circular(20.r),
          color: ColorsManager.gold
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
            mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(suras.suraNameEn,style: TextTheme.of(context).titleLarge,),
                Text(suras.suraNameAr,style: TextTheme.of(context).titleLarge,),
                Text(suras.versesNumber,style: TextTheme.of(context).titleLarge,),
              ],
            ),
            Image.asset(ImageManager.mostRecentImage),
          ],
        ),
      ),
    );
  }
}
