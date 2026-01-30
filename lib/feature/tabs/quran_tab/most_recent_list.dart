
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami_application/core/recent_prefs_manager/recent_prefs_manager.dart';
import 'package:islami_application/core/text_manager/text_manager.dart';
import 'package:islami_application/model/sura_model.dart';
import 'package:islami_application/feature/tabs/quran_tab/most_recent.dart';

class MostRecentList extends StatefulWidget {
  const MostRecentList({super.key});

  @override
  State<MostRecentList> createState() => MostRecentListState();
}

class MostRecentListState extends State<MostRecentList> {
  List<SuraModel> mostRecentsuras=[];
 void fetchmostRecentsuras()async{
    mostRecentsuras =await PrefsManager.getMostRecentSuras();
    setState(() {

    });
  }
  @override
  void initState() {
    super.initState();
    fetchmostRecentsuras();
  }
  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: mostRecentsuras.isNotEmpty? true : false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(TextManager.mostRecently, textAlign: TextAlign.start,
            style: TextTheme
                .of(context)
                .bodySmall,),
          SizedBox(
            height: 150.h,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) => MostRecent(suras:mostRecentsuras[index],mostRecentKey: widget.key as GlobalKey<MostRecentListState>),
              itemCount: mostRecentsuras.length,
              separatorBuilder: (context, index) => SizedBox(width: 16.w,),),
          ),
        ],
      ),
    );
  }
}
