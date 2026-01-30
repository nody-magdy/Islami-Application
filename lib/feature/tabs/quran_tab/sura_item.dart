
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami_application/core/image_manager/image_manager.dart';
import 'package:islami_application/core/route_manager/route_manager.dart';
import 'package:islami_application/feature/tabs/quran_tab/most_recent_list.dart';
import 'package:islami_application/model/sura_model.dart';
import 'package:islami_application/model/sura_detalis_agurments.dart';
import 'package:islami_application/core/recent_prefs_manager/recent_prefs_manager.dart';


class SuraItem extends StatelessWidget {
   SuraItem({super.key,required this.suraModel,required this.mostRecentKey});
  final SuraModel suraModel;
  GlobalKey<MostRecentListState> mostRecentKey;

  @override
  Widget build(BuildContext context) {
    return InkWell(
 onTap: (){
   PrefsManager.saveSouraIndex(suraModel.suraIndex);
   Navigator.pushNamed(context, RouteManager.sura,arguments:SuraDetalisAgurments(suras:suraModel,mostRecent: mostRecentKey));
 },
      child: Row(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Image.asset(ImageManager.souraImageFrame,width: 52.w,height: 52.w),
                Text(suraModel.suraIndex.toString(),style:TextTheme.of(context).titleSmall),
              ],
            ),
            SizedBox(width: 24.w,),
            Column(
              children: [
                Text(suraModel.suraNameEn,style: TextTheme.of(context).bodyMedium),
              Text(suraModel.versesNumber,style: TextTheme.of(context).titleSmall),
              ],
            ),
            Spacer(),
            Text(suraModel.suraNameAr,style:TextTheme.of(context).bodyMedium)
          ],
        ),
    );
  }
}